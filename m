From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Fri, 07 Jan 2022 22:08:47 +0000
Message-ID: <153551.rc780556529@nixpkgs.nixlore.dev>
In-Reply-To: <153551.rc780135775@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.rc780135775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780556529
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,6 +111,16 @@ with pkgs;
>  
>    nix-update-script = callPackage ../common-updater/nix-update.nix { };
>  
> +  ### Push NixOS images into the fixed point

I don't think restricting is necessary, although it does reduce the changes to `release.nix` to make this work. The conditional attr does make the fixpoint attrset strict in `stdenv`, so that could slow down exclusive use of `pkgsStatic` for example (if it isn't already slowed down by that), but that can be fixed by supporting cross invocations later.

First, what you can do is define a module here that you pass as a new optional argument to `release.nix`, which in turn adds it directly in the list of modules that `makeModules` returns, and to the other `modules =` params.
The module then only has to set `nixpkgs.pkgs` and make sure no `nixpkgs.config` is set. Overlays are actually already supported by the `nixpkgs.nix` module.
