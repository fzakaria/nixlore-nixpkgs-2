From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Thu, 15 Jun 2023 09:27:38 +0000
Message-ID: <202665.rc1230724377@nixpkgs.nixlore.dev>
In-Reply-To: <202665.rc1227813569@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev> <202665.rc1227813569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#discussion_r1230724377
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25604,7 +25604,9 @@ with pkgs;
>  
>    octomap = callPackage ../development/libraries/octomap { };
>  
> -  odin = callPackage ../development/compilers/odin { };
> +  odin = callPackage ../development/compilers/odin {
> +    MacOSX-SDK = if darwin.apple_sdk ? sdk then darwin.apple_sdk.sdk else darwin.apple_sdk.MacOSX-SDK;

Honestly, I have no idea how derivations work on darwin. It also seems that odin wants to link to the System framework now, which is near impossible on nix it seems: https://discourse.nixos.org/t/ld-framework-not-found-system/15096

I'm tempted to make this update linux-only and let Darwin support be added by someone else. I don't really have a MacBook to test this myself anyway.
