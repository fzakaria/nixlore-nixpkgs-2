From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add darwin Security to buildInputs
Date: Sun, 16 Aug 2020 13:29:21 +0000
Message-ID: <95556.rc471113270@nixpkgs.nixlore.dev>
In-Reply-To: <95556.rc471066522@nixpkgs.nixlore.dev>
References: <95556@nixpkgs.nixlore.dev> <95556.rc471066522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556#discussion_r471113270
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -89,7 +90,9 @@ stdenv.mkDerivation (args // {
>    patchRegistryDeps = ./patch-registry-deps;
>  
>    nativeBuildInputs = nativeBuildInputs ++ [ cacert git cargo rustc ];
> -  buildInputs = buildInputs ++ stdenv.lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
> +  buildInputs = buildInputs
> +  ++ stdenv.lib.optional stdenv.hostPlatform.isMinGW windows.pthreads
> +  ++ stdenv.lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;

Not to import the discussion of #89563 here. But the underlying problem here is that `buildRustPackage` et al. do not properly define the crate dependency graph in Nix, so it is all or nothing. If dependent crates were also defined as Nix derivations (as e.g. `buildRustCrate` does), then we could just add the `Security` dependency to the small number of crates (`rand` etc.) that require it. In fact, we already have a bunch of these in `defaultCrateOverrides`:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default-crate-overrides.nix

This issue also resurfaces with other Rust crates that depend on a native library., it's just that they are not as widely used. E.g., from a quick grep we have ~90 `buildRustPackage` derivations (out of ~280) that use `openssl`.

**Edit:** removed the last paragraph, too opinionated ;).

**Edit 2:** sorry for repeating your point @LnL7, I didn't see your comment yet.
