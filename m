From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Thu, 05 Nov 2020 12:21:13 +0000
Message-ID: <102347.c722344134@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-722344134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this specific case, I expect Okteta to be built with Qt 5.15. The dependencies which are incorrectly pinned to Qt 5.14 should be unpinned. If the maintainer isn't comfortable un-pinning the dependencies themselves, I hope they will open a bug report about the incorrectly pinned libraries and tag the maintainers.

The issue I opened regarding unpinning deps is https://github.com/NixOS/nixpkgs/issues/100707 . The deps which were supposed to be unpinned are all of kde attrsets, and I had no answer to the question why were they pinned in the 1st place (the commits in https://github.com/NixOS/nixpkgs/pull/97242 didn't explain why) and testing has proved that the changes here were appropriate and that kde does support qt515.

> > Do you have an example?
> 
> Do I have an example of... the default Plasma install depending on Qt 5.12 and Qt 5.15? Yes: Dolphin and Konsole are part of the default installation and are now built with Qt 5.15.

I don't understand. So is there a problem now or not?

```
$ nix-store --query --references $(nix-build --no-out-link -A konsole -A dolphin) | grep qt
/nix/store/dw26fwjr4lgwig2daikfagrpw4w2x8y5-qtbase-5.15.0
/nix/store/0vp7fwmxxympnc4nlan55z8z14q7r5x3-qtdeclarative-5.15.0-bin
/nix/store/anw198g8cb87b2bkhbb5i8vwf9cjjqja-qtwayland-5.15.0-bin
/nix/store/gqw7v161mvb99y6r42xbdy8d8gj6kpn4-qtbase-5.15.0-bin
/nix/store/hdwnp8phf0d6nkkai16nmkxm0ksxigc8-qtsvg-5.15.0-bin
/nix/store/l1bbai6n58zlyqj8i8z2m3kk40z1bmvx-qttools-5.15.0-bin
/nix/store/m6xv8b2g9sm5h0b3141n9r6y0ybf1dln-qtquickcontrols-5.15.0
/nix/store/vh6r2n93w9nppvxm6z785a1560jvqi36-qtquickcontrols2-5.15.0-bin
/nix/store/mcjffi20a1b69mpkzmkh8x0sw5rjh6ip-qtmultimedia-5.15.0-bin
/nix/store/j2hfnvw6hdfjsiazkhb1fcs8ri1nnw16-qtxmlpatterns-5.15.0
```

> ... such as a dependency that does not follow the instructions in [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) for adding Qt libraries to Nixpkgs.

You are ignoring the fact that some people in the past have added packages which they considered back then as applications and they used `libsForQt5.callPackage` in all-psckages (as explained in the manual, ex 15.12), and only afterwards someone else used them as inputs. Maybe the person that used the application as an input should have been smart enough to realize that they are using an input which is not part of libsForQt5, and that may cause incompatibilities. But again, even if one would have thought about it, they should have understand that it might cause incompatibilities only if in the future someone might pin that "application" (which is also an input for the newer package) to a certain qt version - and this is what was done to many packages with reversed dependencies in https://github.com/NixOS/nixpkgs/pull/97242 .

An example of the "phenomena" above is `kile`: Which [used `konsole`](https://github.com/NixOS/nixpkgs/blob/6928309c5147b4b2579f0a25d78cd81bcaa4e38b/pkgs/applications/editors/kile/default.nix#L52) as an input while `konsole` is probably considered by many as an "application", but `konsole` was pinned to qt5.14. Specifically in this case, `kile` was also pinned to qt5.14, so there were no incompatibilities there I think, but it was impossible to make it use 5.15 unless it's `konsole` (and maybe more inputs) was unpinned as well.
