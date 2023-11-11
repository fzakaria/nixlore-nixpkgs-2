From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Sat, 11 Nov 2023 11:01:39 +0000
Message-ID: <249777.rc1390201655@nixpkgs.nixlore.dev>
In-Reply-To: <249777.rc1390174254@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev> <249777.rc1390174254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1390201655
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9428,7 +9428,8 @@ with pkgs;
>  
>    innoextract = callPackage ../tools/archivers/innoextract { };
>  
> -  input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
> +  #python310 as pydbus does not build on 3.11
> +  input-remapper = python310Packages.callPackage ../tools/inputmethods/input-remapper { };

reverting that might have made the nixos test hang or this laptop i tested on is just way too slow, asked ofborg to run them
