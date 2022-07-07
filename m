From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 08:37:48 +0000
Message-ID: <176661.rc915613338@nixpkgs.nixlore.dev>
In-Reply-To: <176661.patch.9659c7abcebb@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev> <176661.patch.9659c7abcebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#discussion_r915613338
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -54,5 +55,31 @@ let
>      # questionable aliases
>      configd = pkgs.darwin.apple_sdk.frameworks.SystemConfiguration;
>      IOKit = pkgs.darwin.apple_sdk.frameworks.IOKit;
> +
> +    callPackage = newScope (lib.optionalAttrs stdenv.isDarwin rec {
> +      inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
> +      darwin = pkgs.darwin.overrideScope (_: prev: { apple_sdk = prev.darwin.apple_sdk_11_0; });

Does this mean the various `darwin.*`, like `Libsystem`, are still the ones built from source and therefore the 10.12 versions?
