From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please add package for gnu/stubs-32.h
Date: Thu, 10 Mar 2022 01:50:03 +0000
Message-ID: <163376.c1063570579@nixpkgs.nixlore.dev>
In-Reply-To: <163376@nixpkgs.nixlore.dev>
References: <163376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163376#issuecomment-1063570579
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, decided to take my own guidance and found [this post](https://discourse.nixos.org/t/how-do-i-compile-32-bit-assembly-with-gcc/6205). Apparently its as simple as using `pkgsi686Linux`.

For example, with a shell.nix file
```
{
  nixpkgs ? import <nixpkgs> {},
  pkgs ? nixpkgs.pkgsi686Linux
}:
with pkgs;
mkShell {
  # builtInputs = [glibc]; # not required since mkShell already pulls this dependency. Also note that it automatically uses the glibc with the 32bit header file
}
```
Then enter the shell with `nix-shell` and then `$CC a.c`. Also, to prove that its indeed compiling to a 32bit, `file` reports
```
a.out: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/n8k71gd1a759s9mmi85iinfdb0ckkzkv-glibc-2.33-108/lib/ld-linux.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped

```
