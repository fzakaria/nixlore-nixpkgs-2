From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 11:54:49 +0000
Message-ID: <176661.rc915785517@nixpkgs.nixlore.dev>
In-Reply-To: <176661.rc915613338@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev> <176661.rc915613338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#discussion_r915785517
X-GitHub-Login: reckenrode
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

It does. I pushed an updated commit that overrides everything in the `darwin` attribute that is based on the SDK version. That’s: `Libsystem`, `LibsystemCross`, `libcharset`, `libunwind`, `objc4`, `configd`, `IOKit`, `Security`, and `CF`.
