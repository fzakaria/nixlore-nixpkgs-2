From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sun, 04 Dec 2022 09:20:55 +0000
Message-ID: <204287.rc1038935956@nixpkgs.nixlore.dev>
In-Reply-To: <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1038935956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20151,7 +20152,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) OpenGL;
>    };
>  
> -  libdevil-nox = libdevil.override {
> +  libdevil-nox = callPackage ../development/libraries/libdevil {
> +    inherit (darwin.apple_sdk.frameworks) OpenGL;
>      libX11 = null;
>      libGL = null;

Let me create a PR that adds a proper option for this.
