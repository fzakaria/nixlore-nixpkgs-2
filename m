From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 29 Aug 2021 20:09:01 +0000
Message-ID: <136107.c907863678@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-907863678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alpine Linux handles it the same way we separate dev and bin outputs except that they don't call it outputs but subpackages. So they build the library with both shared and static libs and then the "fixup" phase automatically splits the static libraries to the static subpackage ($pkgname-static). cf [wiki.alpinelinux.org/wiki/APKBUILD_Reference#static.28.29](https://wiki.alpinelinux.org/wiki/APKBUILD_Reference#static.28.29)

Oh, I thought Alpine was building primarily static libs (must have confused it with some other distro). I wondered how they convince the projects to build statically but if they just use the static libs built by default like we do then that will not help us.

> > Why not do it in the main package? (regarding libglvnd-meson)
> 
> « _To interfer the least with the non static derivations_ ».

I assume non-static `pkgs` could use the Meson-built version too (and it is usually preferred these days) and then it would result in smaller `static.nix`.
