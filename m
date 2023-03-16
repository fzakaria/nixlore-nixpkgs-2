From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: support extra registries
Date: Thu, 16 Mar 2023 13:35:02 +0000
Message-ID: <221381.rc1138675076@nixpkgs.nixlore.dev>
In-Reply-To: <221381.rc1137911981@nixpkgs.nixlore.dev>
References: <221381@nixpkgs.nixlore.dev> <221381.rc1137911981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221381#discussion_r1138675076
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -89,18 +93,22 @@ let
> [...]
>        name = "crate-${pkg.name}-${pkg.version}.tar.gz";
> -      url = "https://crates.io/api/v1/crates/${pkg.name}/${pkg.version}/download";
> +      url = "${registryUrl}/v1/crates/${pkg.name}/${pkg.version}/download";
>        sha256 = checksum;
>      };
>  
> +  registries = {
> +    "registry+https://github.com/rust-lang/crates.io-index" = "https://crates.io/api";

As far as I know, all other use cases start with `git+` and they are already covered by other parameters to this function. Happy to chop off the `registry+` prefix in this API.
