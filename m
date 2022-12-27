From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 27 Dec 2022 20:56:12 +0000
Message-ID: <194475.rc1057911842@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1057911842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -16,62 +16,51 @@
> [...]
> +  # case for `rustfmt`/etc from the `rust-sources).
> +  # Otherwise, everything from the tarball would've been built/tested.
> +  buildAndTestSubdir = finalAttrs.buildAndTestSubdir or null;
>  
>    cargoDeps =
> +    assert cargoVendorDir == null && cargoLock == null
> +        -> !(finalAttrs.cargoSha256 or null != null) && !(finalAttrs.cargoHash or null != null)
> +        -> throw "cargoSha256, cargoHash, cargoVendorDir, or cargoLock must be set";

```suggestion
        -> throw "One of cargoSha256, cargoHash, cargoVendorDir or cargoLock must be set";
```
