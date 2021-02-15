From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mesa: 20.3.5 -> 21.0.1
Date: Mon, 15 Feb 2021 14:04:49 +0000
Message-ID: <109319.rc576214320@nixpkgs.nixlore.dev>
In-Reply-To: <109319.rc556832197@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev> <109319.rc556832197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319#discussion_r576214320
X-GitHub-Login: vcunat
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

I wonder if it could be useful for `*86*-linux` inside WSL, but in any case nothing I'd see as a priority.
