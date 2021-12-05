From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sun, 05 Dec 2021 11:07:22 +0000
Message-ID: <148550.rc762545744@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762545744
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

The benefit of using `fetchurl` is that it allows for tarballs to be mirrored on tarballs.nixos.org
