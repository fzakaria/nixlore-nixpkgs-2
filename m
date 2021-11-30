From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 06:57:30 +0000
Message-ID: <147986.c982339751@nixpkgs.nixlore.dev>
In-Reply-To: <147986@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#issuecomment-982339751
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
```
nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.buildPlatform.config
"x86_64-unknown-linux-gnu"

nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.hostPlatform.config
"x86_64-unknown-linux-gnu"

nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.targetPlatform.config
"x86_64-unknown-linux-gnu"
```

after:
```
nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.buildPlatform.config
"x86_64-unknown-linux-gnu"

nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.hostPlatform.config
"riscv64-unknown-linux-gnu"

nix-repl> pkgsCross.riscv64.rustc.llvmPackages.stdenv.targetPlatform.config
"riscv64-unknown-linux-gnu"
```
