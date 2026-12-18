//
//  VDLMainViewController.m
//  Dropin-Player
//
//  Created by Felix Paul Kühne on 19.11.13.
//  Copyright (c) 2013 VideoLAN. All rights reserved.
//

#import "VDLMainViewController.h"
#import "VDLPlaybackViewController.h"

@interface VDLMainViewController ()

@end

@implementation VDLMainViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
}

- (IBAction)startPlayback:(id)sender
{
    VDLPlaybackViewController *playbackViewController = [[VDLPlaybackViewController alloc] initWithNibName:nil bundle:nil];
    [playbackViewController playMediaFromURL:[NSURL URLWithString:@""]];

    UINavigationController *navCon = [[UINavigationController alloc] initWithRootViewController:playbackViewController];
    navCon.modalPresentationStyle = UIModalPresentationFullScreen;
    [self presentViewController:navCon animated:YES completion:nil];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
