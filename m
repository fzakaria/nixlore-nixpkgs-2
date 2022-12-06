From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskellPackages.gi-xlib:_use_xorg.*_packages_di?= =?utf-8?q?rectly_instead_of_xlib=E2=80=A6?=
Date: Tue, 06 Dec 2022 09:58:39 +0000
Message-ID: <204751.c1339061594@nixpkgs.nixlore.dev>
In-Reply-To: <204751@nixpkgs.nixlore.dev>
References: <204751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204751#issuecomment-1339061594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This file is generated automatically using `hackage2nix`.

Oh, that was not obvious from commits to this file. The top-level comment also does not say what was used to generate the file. `cabal2nix` is a useful hint. Thanks.

> There we have to pick an attribute based on:
> 
> ```
>     pkgconfig-depends: x11 >= 1.6
> ```
> 
> I suspect that `xlibsWrapper` is chosen, since a lot of packages declare `x11` when they want more than just `libX11`.

There are exactly 3 haskell packages that use `xlibsWrapers` in `nixpkgs`:  `gi-xlib`, `greenclip`, `gtk-traymanager`. Does not sound like a lot. At least `gi-xlib` just uses `libX11`. I'll have a look at the rest, but I don't expect anything different.

> If you care about this strongly, you can override this in `configuration-nix.nix` by way of passing `xorg.libX11` as `xlibsWrapper`.
> 
> This PR can't be merged as is, since the changes would be rolled back.

I'll have a look at `cabal2nix` to generate `libX11` depends.

> The other question is, of course, why does this change matter?

I don't think there is a use case for `xlibsWrapper` today at all apart from confusing people by it's very existence. I think it was added as a convenience package right after the modular `xorg` split to postpone fixing dependencies. https://github.com/NixOS/nixpkgs/issues/194054 has a few more examples of packages that pulled it in for no specific reason and cleaned up since.
