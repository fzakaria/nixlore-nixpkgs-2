From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sun, 05 Dec 2021 19:13:25 +0000
Message-ID: <148550.rc762603070@nixpkgs.nixlore.dev>
In-Reply-To: <148550.rc762545744@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.rc762545744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762603070
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,142 +1,136 @@
> [...]
> +  numpyPath = "${python3.pkgs.numpy}/${python3.sitePackages}";
>  in
>  stdenv.mkDerivation rec {
>    pname = "blender";
>    version = "2.93.5";
>  
> -  src = fetchurl {
> +  src = fetchzip {

https://github.com/NixOS/nixpkgs/blob/2f218ac01d9d1c1ef8cca1cd0eb13d4971209b89/maintainers/scripts/find-tarballs.nix#L19-L23

`drv.outputHashMode == "flat"` is required for some reason
