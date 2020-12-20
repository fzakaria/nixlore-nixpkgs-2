From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix 2.4: include lowdown in both buildInputs and nativeBuildInputs.
Date: Sun, 20 Dec 2020 20:18:01 +0000
Message-ID: <107163.c748665634@nixpkgs.nixlore.dev>
In-Reply-To: <107163@nixpkgs.nixlore.dev>
References: <107163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107163#issuecomment-748665634
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does more than that: if I add `strictDeps = true` to nixpkgs without your patch, `nixUnstable` fails to build:
```
src/nix/markdown.cc:7:10: fatal error: lowdown.h: No such file or directory
    7 | #include <lowdown.h>
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [mk/patterns.mk:3: src/nix/markdown.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/y3l65349zf332vh1mjbxijxldfhxqm2z-nix-2.4pre20201118_79aa7d9.drv' failed with exit code 2
error: build of '/nix/store/y3l65349zf332vh1mjbxijxldfhxqm2z-nix-2.4pre20201118_79aa7d9.drv' failed
```
