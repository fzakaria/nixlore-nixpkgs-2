From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Thu, 01 Jun 2023 01:24:14 +0000
Message-ID: <101229.c1571186746@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1571186746
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone successfully using the 10.13 SDK in their Nix darwin builds somehow?

Curious if there is some external repo hosting all known SDKs, even if they're not available in nixpkgs yet?

I think we'll likely start to see more issues around this now that GitHub [have updated their `macos-latest` runner to 10.13](https://github.blog/changelog/2023-04-24-github-actions-macos-13-is-now-available/) - as a result, some libraries that conditionally target newer APIs by checking the underlying OS version at build time are going to start failing with linker errors when they try to link to SDK functions that only exist in 10.13 as nixpkgs is only providing the 10.12 SDK.

~~We've run into this recently attempting to build the `sysinfo` crate depenency on the new `macos-latest` runner https://github.com/FuelLabs/fuel.nix/issues/64 - it appears to attempt to use [the `_kCFURLVolumeAvailableCapacityForImportantUsageKey` API](https://developer.apple.com/documentation/corefoundation/kcfurlvolumeavailablecapacityforimportantusagekey) when built on 10.13 which is only available on 10.13+.~~ I was mistaken! [See below](https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1571192447).

Are there any active WIPs adding `apple_sdk_13_0` to nixpkgs?
