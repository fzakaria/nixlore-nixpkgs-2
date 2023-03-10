From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 10 Mar 2023 22:16:33 +0000
Message-ID: <209870.c1464546176@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1464546176
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to test if built bootstrap tools can rebuild the system. But I was not able to build `bootstrapTools` itself. Needs a bit of reference hygiene:

```
$ nix build --no-link -f ./pkgs/stdenv/linux/make-bootstrap-tools.nix bootstrapFiles
error: output '/nix/store/0ac0rc4kiwm9zdmrsrq0rwhwh509h5am-stdenv-bootstrap-tools' is not allowed to refer to the following paths:
         /nix/store/g61r6ddnljahm77b9gg2rfywdw9kyjw5-gcc-12.2.0-libgcc
error: 1 dependencies of derivation '/nix/store/xm6v7ijs0b4k2wf6q62zbny6cbdffyk5-bootstrap-tools.tar.xz.drv' failed to build
```
