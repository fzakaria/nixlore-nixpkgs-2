From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust/cargo.nix: fix `pkgsCross.*.cargo` again
Date: Sat, 22 Apr 2023 21:48:40 +0000
Message-ID: <227683.rc1174468550@nixpkgs.nixlore.dev>
In-Reply-To: <227683.rc1174466962@nixpkgs.nixlore.dev>
References: <227683@nixpkgs.nixlore.dev> <227683.rc1174466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227683#discussion_r1174468550
X-GitHub-Login: ghost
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

Yep, you're right: 83ccdd2d92fa
