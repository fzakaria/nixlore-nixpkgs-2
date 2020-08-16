From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add darwin Security to buildInputs
Date: Sun, 16 Aug 2020 07:04:19 +0000
Message-ID: <95556.rc471075565@nixpkgs.nixlore.dev>
In-Reply-To: <95556.rc471066522@nixpkgs.nixlore.dev>
References: <95556@nixpkgs.nixlore.dev> <95556.rc471066522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556#discussion_r471075565
X-GitHub-Login: zowoq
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

I guess my point is that the end result isn't really any different to `go`.

`rustc` / `cargo` need it and ~40% of `buildRustPackage`s also need it.

Some packages are broken/disabled on darwin just because they are missing `Security`.
