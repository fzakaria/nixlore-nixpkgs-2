From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sun, 20 Feb 2022 13:30:20 +0000
Message-ID: <161003.c1046238600@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1046238600
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the shout out!  Unfortunately, I don't think this approach is going to work (see comment).

Since ImageMagick is already available, couldn’t the script get the icon’s dimensions and filter out ones with inappropriate sizes? Apple has a  [list of sizes][icon-sizes], which could be used to drive the filtering.

> Although, I don't fully understand why using a `.icns` file in your case produces a different corner shape?  Is that a setting of the `.icns` file or something that can be set in the plist?

macOS appears to modify the icon if `CFBundleIconFiles` is used. 

According to the [documentation][doc], it’s supposedly only available on iOS. I suspect it was added for Catalyst, but Apple didn’t go all the way and implement support for alternate icons or other features still only available on iOS. I’m curious what it does on older versions of macOS (particularly 10.14 and older).

[doc]: https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html
[icon-sizes]: https://developer.apple.com/design/human-interface-guidelines/macos/icons-and-images/app-icon/#app-icon-sizes
