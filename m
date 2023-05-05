From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference on `xgcc-*-libgcc` package
Date: Fri, 05 May 2023 05:49:37 +0000
Message-ID: <227981.c1535725883@nixpkgs.nixlore.dev>
In-Reply-To: <227981@nixpkgs.nixlore.dev>
References: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981#issuecomment-1535725883
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The required dependency is `xgcc-12.2.0-libgcc`, not `gcc-12.2.0-libgcc`:

Ah, try `stdenv.cc.cc.stdenv.cc.cc.libgcc` (note the extra `.stdenv.cc.cc` which means "the compiler that compiled that compiler):

```
nix-instantiate . -A stdenv.cc.cc.stdenv.cc.cc
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/wg247ls59dbnd2mipj2daifq33mbr5kv-xgcc-12.2.0.drv
```
