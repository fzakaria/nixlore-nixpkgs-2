From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Sat, 22 Aug 2020 10:32:46 +0000
Message-ID: <95542.rc475076817@nixpkgs.nixlore.dev>
In-Reply-To: <95542.rc474443549@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.rc474443549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r475076817
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -66,14 +72,126 @@ let
>      else ''
>        cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
>      '';
> +  
> +  targetIsJSON = stdenv.lib.hasSuffix ".json" target;
> +
> +  rustSrc = stdenv.mkDerivation {

How big is `tools` compared to the rest?
