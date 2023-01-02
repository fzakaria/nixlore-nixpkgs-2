From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:20:51 +0000
Message-ID: <208478.rc1059883586@nixpkgs.nixlore.dev>
In-Reply-To: <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059883586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -388,6 +457,14 @@ in
> [...]
> +  #
> +  # resulting stage5 (final) stdenv:
> +  # - coreutils, binutils: from nixpkgs, built by nixpkgs toolchain
> +  # - glibc: from nixpkgs, built by bootstrapFiles toolchain
> +  # - gcc: from nixpkgs, built by bootstrapFiles toolchain. Can assume
> +  #        it has almost no code from bootstrapTools as gcc bootstraps
> +  #        internally. The only exceptions are crt files from glibc
> +  #        built by bootstraTools used to link executables and libraries.

```suggestion
  #        built by bootstrapTools used to link executables and libraries,
  #        and the bootstrapTools-built, statically-linked
  #        lib{mpfr,mpc,gmp,isl}.a which are linked into the final gcc
  #        (see commit cfde88976ba4cddd01b1bb28b40afd12ea93a11d).
```
