From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Sat, 18 Feb 2023 09:02:34 +0000
Message-ID: <91850.rc1110917060@nixpkgs.nixlore.dev>
In-Reply-To: <91850.patch.c9c200fc9b9e@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev> <91850.patch.c9c200fc9b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#discussion_r1110917060
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -19,9 +19,14 @@ with pkgs;
> [...]
> +    , pythonAttr ? null
>      , self # is pythonOnHostForTarget
>      }: let
>        pythonPackages = callPackage
> +        # Function that when called
> +        # - imports python-packages.nix
> +        # - adds spliced package sets to the package set
> +        # - applies overrides from `packageOverrides` and `pythonPackagesOverlays`.

comment uses the previous name, now pythonPackagesExtensions
