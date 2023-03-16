From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: support extra registries
Date: Thu, 16 Mar 2023 00:16:42 +0000
Message-ID: <221381.rc1137911981@nixpkgs.nixlore.dev>
In-Reply-To: <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
References: <221381@nixpkgs.nixlore.dev> <221381.patch.48dc4386a44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221381#discussion_r1137911981
X-GitHub-Login: figsoda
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

should we limit all the extra registries to be "registry+"? are there legit use cases where the source wouldn't start with "registry+"?

```suggestion
    "https://github.com/rust-lang/crates.io-index" = "https://crates.io/api";
```
