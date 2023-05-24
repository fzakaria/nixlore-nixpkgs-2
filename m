From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: don't ignore unknown arguments
Date: Wed, 24 May 2023 14:38:04 +0000
Message-ID: <233784.rc1204281455@nixpkgs.nixlore.dev>
In-Reply-To: <233784.patch.24cec5591600@nixpkgs.nixlore.dev>
References: <233784@nixpkgs.nixlore.dev> <233784.patch.24cec5591600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233784#discussion_r1204281455
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -53,12 +53,16 @@ in
> [...]
> +      };
>      in {
>        # Packages suitable for build-time, e.g. `build.rs`-type stuff.
>        buildRustPackages = (selectRustPackage buildPackages).packages.stable;
>        # Analogous to stdenv
> -      rustPlatform = makeRustPlatform self.buildRustPackages;
> +      rustPlatform = makeRustPlatform {
> +        inherit (self.buildRustPackages) cargo rustc;

should we include cargo-auditable here? are there any cross-compilation implications?

same question for the one below
