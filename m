From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 29 Aug 2021 19:49:55 +0000
Message-ID: <136107.c907859295@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-907859295
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > How does e.g. Alpine handle this?

Alpine Linux handles it the same way we separate dev and bin outputs except that they don't call it outputs but subpackages. So they build the library with both shared and static libs and then the "fixup" phase automatically splits the static libraries to the static subpackage ($pkgname-static). cf https://wiki.alpinelinux.org/wiki/APKBUILD_Reference#static.28.29

 > Why not do it in the main package? (regarding libglvnd-meson)

« _To interfer the least with the non static derivations_ ».
