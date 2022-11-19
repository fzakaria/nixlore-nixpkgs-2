From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 14:35:30 +0000
Message-ID: <201734.c1320898547@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320898547
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some overrides still missing
> 
> `pkgsCross.aarch64-multiplatform.nix`:
> 
> https://github.com/NixOS/nixpkgs/blob/bc5e0b3dae45d858980cead0cb657a38d1be5e22/pkgs/tools/package-management/nix/default.nix#L14-L20
> 
> In the drvs, `--enable-large-config` is gone, as well as a similar pattern for the aws sdk on the lines below the listed ones.

```
nix-repl> a = pkgsCross.aarch64-multiplatform.__splicedPackages.boehmgc.override { enableLargeConfig = true; }

nix-repl> a.configureFlags
[ "--enable-cplusplus" "--with-libatomic-ops=none" "--enable-mmap" "--enable-large-config" "--build=x86_64-unknown-linux-gnu" "--host=aarch64-unknown-linux-gnu" ]

nix-repl> w = a.overrideAttrs (drv: { something = "hi"; })

nix-repl> w.something
"hi"

nix-repl> w.configureFlags
[ "--enable-cplusplus" "--with-libatomic-ops=none" "--enable-mmap" "--enable-large-config" "--build=x86_64-unknown-linux-gnu" "--host=aarch64-unknown-linux-gnu" ]
```

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.nix.boehmgc.configureFlags
[ "--enable-cplusplus" "--with-libatomic-ops=none" "--enable-mmap" "--enable-large-config" "--build=x86_64-unknown-linux-gnu" "--host=aarch64-unknown-linux-gnu" ]
```
which attr are you talking about? they seem to be there
