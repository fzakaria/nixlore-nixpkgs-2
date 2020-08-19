From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add darwin Security to buildInputs
Date: Wed, 19 Aug 2020 06:08:12 +0000
Message-ID: <95556.rc472740999@nixpkgs.nixlore.dev>
In-Reply-To: <95556.rc471066522@nixpkgs.nixlore.dev>
References: <95556@nixpkgs.nixlore.dev> <95556.rc471066522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556#discussion_r472740999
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

> Yes, `buildRustPackage` already has multiple issues. I don't see why `Security` is a hill to die on.

I agree that it is very tedious, so perhaps we should be pragmatic about this particular case. It is not required by the Rust standard library, but that's because the standard library does not carry (proper) RNG support and most packages do need it anyway (or some transitive dependency).
