From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pureref
Date: Mon, 21 Aug 2023 18:32:41 +0000
Message-ID: <250520.c1686830973@nixpkgs.nixlore.dev>
In-Reply-To: <250520@nixpkgs.nixlore.dev>
References: <250520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250520#issuecomment-1686830973
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not have negative effects on the reproducibility of the system because the hash of the AppImage is kept track of in the derivation of pureref, so it's not like any arbitrary AppImage will be accepted. Yes, it unfortunately adds a manual step to the build process, but it's still reproducible thanks to the hash.

If for some reason to really *really* want to avoid having to add the AppImage file to the Nix store manually (and I wouldn't recommend this), you can do an override of the [package `src`](https://github.com/NixOS/nixpkgs/blob/d680ded26da5cf104dd2735a51e88d2d8f487b4d/pkgs/applications/graphics/pureref/default.nix#L7-L11) to point to a copy of PureRef-1.11.1_x64.Appimage sitting in your Nix configuration repository.

I actually investigated this when originally packaging pureref, because in the [AUR (Arch User Repository) packaging for pureref](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=pureref) they do the following to automatically get a download key & download pureref without any manual user intervention:

```
key=$(curl https://www.pureref.com/download.php 0>/dev/null | sed -n -e 's/^.*var key = "\(.*\)".*/\1/p')
source=("${pkgname}-${pkgver}.deb::https://www.pureref.com/files/build.php?build=LINUX64.deb&downloadKey=$key")
```

I remember being told doing something similar in Nix wouldn't be feasible, but I don't remember why, it's been a while. If you want to figure out a way to get this to work feel free to open a PR.

Hope this helps!
