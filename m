From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_image_2_0: use finalAttrs, remove version,hash from inputs, remove patch version from attr
Date: Sun, 14 Jan 2024 19:39:04 +0000
Message-ID: <217164.rc1451791243@nixpkgs.nixlore.dev>
In-Reply-To: <217164.rc1451768832@nixpkgs.nixlore.dev>
References: <217164@nixpkgs.nixlore.dev> <217164.rc1451768832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217164#discussion_r1451791243
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9258,7 +9258,10 @@ self: super: with self; {
>  
>    piccata = callPackage ../development/python-modules/piccata { };
>  
> -  pick = callPackage ../development/python-modules/pick { };
> +  pygame = callPackage ../development/python-modules/pygame {
> +    inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
> +    SDL2_image = pkgs.SDL2_image_2_0_5;
> +  };

Evaluation still fails with `attribute 'pygame' already defined at /home/runner/work/nixpkgs/nixpkgs/pkgs/top-level/python-packages.nix:9263:3`
