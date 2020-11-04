From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Wed, 04 Nov 2020 15:14:53 +0000
Message-ID: <102347.c721791448@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-721791448
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IIRC, there was already 5.12 and 5.14 likely to be present, or did you mean 5.15 in addition to this?
> 
> There should only have been Qt 5.14 if you install the KDE PIM suite, which is unavoidable because KDE PIM depends on the newer Qt. The desktop alone only depended on Qt 5.12, but now it depends on both Qt 5.12 and Qt 5.15.

Do you have an example?

> > It's better to have more qt versions in the closure then broken packages.
> 
> I strongly disagree. If a maintainer is bothered that their package is broken, they should fix the package.

The issue is more complicated then that, and I oversimplified it previously. My opinion is that we shouldn't expect  _every_ maintainer of such a broken package to comply with the override you forced for all kde attrsets, and that was inherited in the widest scope [here](https://github.com/NixOS/nixpkgs/blob/6928309c5147b4b2579f0a25d78cd81bcaa4e38b/pkgs/top-level/all-packages.nix#L21702-L21732) which is the override and the inheritance that broke many packages. Let's take as an example `okteta` which was broken before this PR, i.e at e.g 6928309c5147b4b2579f0a25d78cd81bcaa4e38b : 

Here's how it was defined:

https://github.com/NixOS/nixpkgs/blob/6928309c5147b4b2579f0a25d78cd81bcaa4e38b/pkgs/top-level/all-packages.nix#L21733-L21734

It builds, but it was using qtbase 5.15 but other qt libraries from kde attrsets built with qt5.14. So should it also use qt5.14? Just because it's inputs are by default built with qt5.14? What is the casual maintainer of it is expected to do? Do you expect every package maintainer to realize that because of this:

https://github.com/NixOS/nixpkgs/blob/6928309c5147b4b2579f0a25d78cd81bcaa4e38b/pkgs/top-level/all-packages.nix#L13328-L13329

And alike, their package is broken? I consider myself somewhat experienced with Nix and it took me quiet some time to understand what's wrong with everything.

Say the maintainer does understand the above, and they still want to use qt5.15 for their package, do they need to override the `libsForQt5.callPackage` function with a `newScope`? Do you truly think that's more sensible then the current situation? (Which I still don't understand what's wrong with it).

Even if all of these maintainers would have understood the reason for their package to break, did we expect them to think "I know that the kde override breaks my package but I don't know why all kde attrsets are stuck with qt5.14 and I won't touch it because it's @ttuegel's land, so I'll put an ugly override in all-packages such as [this](https://github.com/NixOS/nixpkgs/blob/6928309c5147b4b2579f0a25d78cd81bcaa4e38b/pkgs/top-level/all-packages.nix#L9399-L9410), so my package will use qt5.15 but still work"? For how long did we plan to pin kde to use qt5.14?
