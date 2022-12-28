From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 28 Dec 2022 11:43:42 +0000
Message-ID: <194475.rc1058288948@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.72d0ef4f203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1058288948
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -86,22 +75,31 @@ let
> [...]
> -  RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
> +previousAttrs:
> +
> +lib.optionalAttrs useSysroot {
> +  RUSTFLAGS =
> +    # Tests don't currently work for `no_std`, and all custom sysroots are currently built without `std`.
> +    # See https://os.phil-opp.com/testing/ for more information.
> +    assert useSysroot -> !(finalAttrs.doCheck or true);

```suggestion
    assert !(finalAttrs.doCheck or true);
```

implied by `optionalAttrs` now.
