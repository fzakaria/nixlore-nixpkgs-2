From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskellPackages.gi-xlib:_use_xorg.*_packages_di?= =?utf-8?q?rectly_instead_of_xlib=E2=80=A6?=
Date: Tue, 06 Dec 2022 08:55:39 +0000
Message-ID: <204751.c1338985824@nixpkgs.nixlore.dev>
In-Reply-To: <204751@nixpkgs.nixlore.dev>
References: <204751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204751#issuecomment-1338985824
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file is generated automatically using `hackage2nix`. There we have to pick an attribute based on:

```
    pkgconfig-depends: x11 >= 1.6
```

I suspect that `xlibsWrapper` is chosen, since a lot of packages declare `x11` when they want more than just `libX11`.

If you care about this strongly, you can override this in `configuration-nix.nix` by way of passing `xorg.libX11` as `xlibsWrapper`.

This PR can't be merged as is, since the changes would be rolled back. The other question is, of course, why does this change matter?
