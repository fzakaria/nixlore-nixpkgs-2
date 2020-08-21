From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 07:03:10 +0000
Message-ID: <95542.rc474448690@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r474448690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -66,14 +72,126 @@ let
> [...]
> +
> +  sysrootSrc = let
> +    parentToml = builtins.readFile (src + /Cargo.toml);
> +    parentTomlParsed = builtins.fromTOML parentToml;
> +    parentProfile = if builtins.hasAttr "profile" parentTomlParsed
> +                    then parentTomlParsed.profile else {};
> +    sysrootProfileToml = toTOML parentProfile;
> +  in stdenv.mkDerivation {

I would prefer if this parsing logic would be moved to the build time rather than evaluation time. Otherwise whenever nix wants to build this package it would also need to download the source for it, which is expensive on hydra and the final client that tries to download the binary package from the cache. Within nixpkgs we don't allow import-from-derivation for this reason.
