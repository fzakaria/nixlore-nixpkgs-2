From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Sat, 18 Mar 2023 11:44:04 +0000
Message-ID: <221692.rc1141000219@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1141000219
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29552,6 +29552,12 @@ with pkgs;
>  
>    grisbi = callPackage ../applications/office/grisbi { gtk = gtk3; };
>  
> +  gscreenshot = callPackage ../applications/graphics/gscreenshot {
> +    inherit (python310Packages) buildPythonApplication pillow pygobject3
> +    setuptools xlib;
> +    inherit xclip xdg-utils;
> +  };

A few things: 

1. Why do you have `xclip ? null` and `xdg-utils ? null` in the argument list if you explicitly add them to the argument list anyway.
2. Do you actually need `python310` or any `python3` would do?
3. This is not the usual nixpkgs way of using `callPackage`. You should avoid using explicit arguments: I think you should instead do the following:
    * accept `python3Packages` directly, and use that to provide the packages to `propagatedBuildInputs`.
    * remove all explicit arguments from your `callPackage` call
