From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.d-bus: Fix for GHC 8.10.1+
Date: Thu, 23 Sep 2021 13:24:14 +0000
Message-ID: <138937.rc714793364@nixpkgs.nixlore.dev>
In-Reply-To: <138937.rc713898388@nixpkgs.nixlore.dev>
References: <138937@nixpkgs.nixlore.dev> <138937.rc713898388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138937#discussion_r714793364
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -605,6 +605,19 @@ self: super: {
>      '';
>    });
>  
> +  d-bus = let
> +    # Unreleased version for reasons...
> +    newer = overrideSrc super.d-bus {
> +      src = final.fetchFromGitHub {

Whoops. Should be fixed.

I've updated `hackage-packages.nix` and ran `nix-build . -A haskellPackages.d-bus` (which suceeds).
