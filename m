From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: support debug builds
Date: Wed, 03 Mar 2021 18:49:22 +0000
Message-ID: <115008.rc586691590@nixpkgs.nixlore.dev>
In-Reply-To: <115008.r603234846@nixpkgs.nixlore.dev>
References: <115008@nixpkgs.nixlore.dev> <115008.r603234846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115008#discussion_r586691590
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -102,6 +102,7 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
>    inherit buildAndTestSubdir cargoDeps;
>  
>    cargoBuildType = buildType;
> +  cargoBuildProfileFlag = lib.optionalString (buildType != "debug") "--${buildType}";

This should IMO not be done in `default.nix`, because then everyone who uses one of the hooks needs to define  `cargoBuildProfileFlag`. The hooks that use `cargoBuildType` (`cargoBuildHook` and `cargoCheckHook`) should contain the logic to add a flag when `cargoBuildType != debug`.
