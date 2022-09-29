From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corrscope: 0.8.0 -> 0.8.1
Date: Thu, 29 Sep 2022 10:37:48 +0000
Message-ID: <193339.c1262094194@nixpkgs.nixlore.dev>
In-Reply-To: <193339@nixpkgs.nixlore.dev>
References: <193339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193339#issuecomment-1262094194
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check why corrscope fails to build?

x86_64-linux
`error: building of '/nix/store/yc3hknlxyivq44za6y4plfgi1i6sh5cg-python3.10-scipy-1.9.1.drv!out' from .drv file timed out after 3600 seconds`

x86_64-darwin
`error: building of '/nix/store/sil4wv2ccr2rf6khr46asvvgywxvd3r5-llvm-11.1.0.drv!lib,out' from .drv file timed out after 3600 seconds`

Just timeouts it seems. Checking out the branch & doing `nix-build . -A corrscope` works for me on both x86_64-linux and x86_64-darwin. I would try to give this a more thorough `nixpkgs-review` on the latter, but it dies on an eval issue introduced by #192632.

> ```
> error: anonymous function at <...>/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix:3:1 called with unexpected argument 'gtkSupport'
> ...
> at <...>/pkgs/top-level/java-packages.nix:48:12:
> ```
---

> Also it would be nice to squash the appnope commits a bit.

Done.
