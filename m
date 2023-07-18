From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-embedded.llvmPackages_16.stdenv.mkDerivation failure
Date: Tue, 18 Jul 2023 22:19:28 +0000
Message-ID: <235675.c1641065711@nixpkgs.nixlore.dev>
In-Reply-To: <235675@nixpkgs.nixlore.dev>
References: <235675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235675#issuecomment-1641065711
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer
```nix
pkgs.pkgsCross.aarch64-embedded.hello.override { stdenv = pkgs.pkgsCross.aarch64-embedded.llvmPackages_16.stdenv; }
```
with `--keep-failed`
`config.log` shows

```
clang-16: error: unable to execute command: Executable "ld.lld" doesn't exist!
clang-16: error: ld.lld command failed with exit code 1 (use -v to see invocation)
```
