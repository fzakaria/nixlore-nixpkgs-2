From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:41:16 +0000
Message-ID: <108022.rc550419508@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/megaglest/default.nix b/pkgs/games/megaglest/default.nix
> @@ -28,17 +28,16 @@ stdenv.mkDerivation {
> [...]
> -          -DBUILD_MEGAGLEST_MODEL_VIEWER=On
> -  '';
> +  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=$out"
> +                 "-DBUILD_MEGAGLEST=On"
> +                 "-DBUILD_MEGAGLEST_MAP_EDITOR=On"
> +                 "-DBUILD_MEGAGLEST_MODEL_IMPORT_EXPORT_TOOLS=On"
> +                 "-DBUILD_MEGAGLEST_MODEL_VIEWER=On"
> +               ];

```suggestion
  cmakeFlags = [
    "-DCMAKE_INSTALL_PREFIX=$out"
    "-DBUILD_MEGAGLEST=On"
    "-DBUILD_MEGAGLEST_MAP_EDITOR=On"
    "-DBUILD_MEGAGLEST_MODEL_IMPORT_EXPORT_TOOLS=On"
    "-DBUILD_MEGAGLEST_MODEL_VIEWER=On"
  ];
```
