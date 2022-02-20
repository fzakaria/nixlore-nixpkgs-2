From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sun, 20 Feb 2022 15:35:51 +0000
Message-ID: <161003.c1046263630@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1046263630
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the shout out!  Unfortunately, I don't think this approach is going to work (see comment).
> 
> Since ImageMagick is already available, couldn’t the script get the icon’s dimensions and filter out ones with inappropriate sizes? Apple has a [list of sizes](https://developer.apple.com/design/human-interface-guidelines/macos/icons-and-images/app-icon/#app-icon-sizes), which could be used to drive the filtering.

Yep, that's an approach I did consider and I started coding it up.  I've pushed my work [here](https://github.com/hexagonal-sun/nixpkgs/commit/181dd4ee854429345d69055acefef20ff4839421); feel free to use that if you'd like to have a go at implementing it. Note that this was a WIP at the time and so does need a bit of clean up.  I gave up once I found I had to also account for image bit depth given a particular size.  The good news is that the `element-desktop` icons work as a good test case for this as they hit both of these problems.

Admittedly, it would be nice to have icons in the `.icns` format, then we could also remove the hack [here](https://github.com/NixOS/nixpkgs/blob/7a27a16e6d3bf942f63727587fbdd00055b1ebf0/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix#L15). 

> 
> > Although, I don't fully understand why using a `.icns` file in your case produces a different corner shape?  Is that a setting of the `.icns` file or something that can be set in the plist?
> 
> macOS appears to modify the icon if `CFBundleIconFiles` is used.
> 
> According to the [documentation](https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html), it’s supposedly only available on iOS. I suspect it was added for Catalyst, but Apple didn’t go all the way and implement support for alternate icons or other features still only available on iOS. I’m curious what it does on older versions of macOS (particularly 10.14 and older).

Interesting, so it looks like we're a bit stuck if we use `CFBundleIconFiles`?
