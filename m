From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 05:23:23 +0000
Message-ID: <237439.rc1303816363@nixpkgs.nixlore.dev>
In-Reply-To: <237439.r1592784087@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.r1592784087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1303816363
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/Cargo.toml b/pkgs/test/by-name/check-references/Cargo.toml
> @@ -0,0 +1,8 @@
> +[package]
> +name = "check-references"

This tool doesn't seem to handle subdirectories (below the directory containing `package.nix`) the way the RFC intends.

For example, I tried running it on `pkgs/development/compilers/gcc` has a subdirectory `common` which contains `.nix` files which refer to `../patches/` at commit 86d0c37bba6b7f8ca20ebd834e793d05be51e40e (this PR) and got a lot of errors:

```
$ result/bin/check-references pkgs/development/compilers/gcc
- pkgs/development/compilers/gcc/10/default.nix: File  at line 57 contains the path expression "../fix-bug-80431.patch" which may point outside the directory of that package.
- pkgs/development/compilers/gcc/10/default.nix: File  at line 58 contains the path expression "../11/fix-struct-redefinition-on-glibc-2.36.patch" which may point outside the directory of that package.
- pkgs/development/compilers/gcc/10/default.nix: File  at line 59 contains the path expression "../libstdc++-target.patch" which may point outside the directory of that package.
- pkgs/development/compilers/gcc/10/default.nix: File  at line 60 contains the path expression "../no-sys-dirs.patch" which may point outside the directory of that package.
- pkgs/development/compilers/gcc/10/default.nix: File  at line 61 contains the path expression "../no-sys-dirs-riscv.patch" which may point outside the directory of that package.
...
```

My understanding is that these sorts of references are allowed by the RFC, because these references remain within the `gcc` package directory (which will soon be `pkgs/by-name/gc/gcc/`).
