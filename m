From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.d-bus: Fix for GHC 8.10.1+
Date: Wed, 22 Sep 2021 12:39:24 +0000
Message-ID: <138937.rc713898388@nixpkgs.nixlore.dev>
In-Reply-To: <138937.patch.2a194d990f76@nixpkgs.nixlore.dev>
References: <138937@nixpkgs.nixlore.dev> <138937.patch.2a194d990f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138937#discussion_r713898388
X-GitHub-Login: maralorn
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

There is no final variable in this file.
