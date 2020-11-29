From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 21:53:43 +0000
Message-ID: <105151.c735464029@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735464029
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly all of the uses of `makeDesktopItem` in nixpkgs copy or link the desktop files. The only other use is in documentation module:

https://github.com/NixOS/nixpkgs/blob/9a01e978244c2d7e20b97533309f02ba93933a8c/nixos%2Fmodules%2Fmisc%2Fdocumentation.nix#L62-L77

Using `makeDesktopItem` to create directly installable or symlinkable packages which doesn't use `copyDesktopItems` is a nice feature in that case.



> I suppose `makeDesktopItem` could just put the result in `$out` not `$out/share/applications` to hint that it's up to `copyDesktopItems` to install them in the right place.

This sounds feasable. `copyDesktopItems` can use `stripHash` to get the target filename directly from `$out`. For uses of `makeDesktopItem` without `copyDesktopItems`, a attrbiute could be added to use `$out/share/applications` instead of `$out`.

Changing the default to `$out` would sadly break all uses of `makeDesktopItem` outside of nixpkgs.
