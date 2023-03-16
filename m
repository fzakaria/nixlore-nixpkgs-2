From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.13.1 -> 1.14.0 and optional ROCm support
Date: Thu, 16 Mar 2023 02:00:52 +0000
Message-ID: <221347.rc1137999172@nixpkgs.nixlore.dev>
In-Reply-To: <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
References: <221347@nixpkgs.nixlore.dev> <221347.patch.8f1c68db169b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221347#discussion_r1137999172
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -1,7 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen
> -, numactl, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, doxygen, numactl
> +, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin, pkgconfig

```suggestion
, rdma-core, libbfd, libiberty, perl, zlib, symlinkJoin, pkg-config
```

I got this error:

```
error: Function called without required argument "pkgconfig" at /home/gabriel/.cache/nixpkgs-review/pr-221347/nixpkgs/pkgs/development/libraries/ucx/default.nix:2, did you mean "pkg-config" or "pkgconf"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/f6qs6s51w6prb5lpz4klk85rywn4p1jb-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/nix-shell.tbsz32/tmpvbui2i38; }) failed to run, /tmp/nix-shell.tbsz32/tmpvbui2i38 was stored inspection
```

`pkgconfig` is a Python module. Did you perhaps mean to import `pkg-config`?
