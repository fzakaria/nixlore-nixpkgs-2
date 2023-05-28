From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 12:07:49 +0000
Message-ID: <233506.rc1208530637@nixpkgs.nixlore.dev>
In-Reply-To: <233506.rc1208497206@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.rc1208497206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208530637
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, gcc_multi

The package _can't_ be "mainly 64-bit", because the package

```make
LDFLAGS = -L ../lib -Wl,-rpath,\$$ORIGIN/../lib -m32 
```

x86_64 can run 32-bit binaries, so if you've used this package before, that's almost certainly what's been happening.

To check I'm correct about this, I built the package in an x86_64 Fedora container, and it produced a 32-bit binary:

```
src/OpenBUGSCli: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux.so.2, BuildID[sha1]=57db2dd73a4471086ffcf4e3208776d5013b3fc0, for GNU/Linux 3.2.0, not stripped
```
