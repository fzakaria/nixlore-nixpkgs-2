From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust/cargo.nix: fix `pkgsCross.*.cargo` again
Date: Sat, 22 Apr 2023 21:37:46 +0000
Message-ID: <227683.rc1174466962@nixpkgs.nixlore.dev>
In-Reply-To: <227683.patch.0ac955ad63e2@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev> <227683.patch.0ac955ad63e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683#discussion_r1174466962
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -1,14 +1,15 @@
> [...]
> +, pkgsBuildBuild
>  }:
>  
> -rustPlatform.buildRustPackage.override {
> +rustPlatform.buildRustPackage.override (lib.optionalAttrs (!cargo-auditable.meta.broken) {
>    cargo-auditable = cargo-auditable.bootstrap;
> -} {
> +}) ({

is this necessary? I was able to build `pkgsCross.aarch64-multiplatform.cargo` without this
