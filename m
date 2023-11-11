From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-remapper: 1.5.0 -> 2.0.1
Date: Sat, 11 Nov 2023 08:20:35 +0000
Message-ID: <249777.rc1390174254@nixpkgs.nixlore.dev>
In-Reply-To: <249777@nixpkgs.nixlore.dev>
References: <249777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249777#discussion_r1390174254
X-GitHub-Login: ghost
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

pydbus supports python3.11 as of #263669
```suggestion
  input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
```
