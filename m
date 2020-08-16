From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add darwin Security to buildInputs
Date: Sun, 16 Aug 2020 13:22:35 +0000
Message-ID: <95556.rc471112522@nixpkgs.nixlore.dev>
In-Reply-To: <95556.rc471066522@nixpkgs.nixlore.dev>
References: <95556@nixpkgs.nixlore.dev> <95556.rc471066522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556#discussion_r471112522
X-GitHub-Login: LnL7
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

Well the real problem here is that we don't build crates separately, this is an issue for all native libraries. With something like crate2nix only a few special crates would have to be annotated at which point all other crates can inherit that automatically.
