From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mesa: 20.3.5 -> 21.0.1
Date: Wed, 13 Jan 2021 21:14:12 +0000
Message-ID: <109319.rc556832197@nixpkgs.nixlore.dev>
In-Reply-To: <109319.patch.a2afa43fb1c6@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev> <109319.patch.a2afa43fb1c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319#discussion_r556832197
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -115,7 +110,8 @@ stdenv.mkDerivation {
>      "-Dva-libs-path=${placeholder "drivers"}/lib/dri"
>      "-Dd3d-drivers-path=${placeholder "drivers"}/lib/d3d"
>      "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
> -    "-Dosmesa=${if enableOSMesa then "gallium" else "none"}" # used by wine
> +    "-Dosmesa=${boolToString enableOSMesa}" # used by wine
> +    "-Dmicrosoft-clc=disabled" # TODO: Auto-feature that requires cmake and llvmPackages.clang

I'll have a closer look regarding `microsoft-clc` later. Simply adding cmake and llvmPackages.clang is apparently not enough but I'm not sure if we should enable it anyway. Opinions welcome ;)
