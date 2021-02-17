From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mesa: 20.3.5 -> 21.0.1
Date: Wed, 17 Feb 2021 16:07:38 +0000
Message-ID: <109319.rc577739882@nixpkgs.nixlore.dev>
In-Reply-To: <109319.rc556832197@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev> <109319.rc556832197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319#discussion_r577739882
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

Yeah, I agree that it could/should certainly be useful in that case. But IIRC using Mesa from Nixpkgs outside of NixOS is still tricky and I'm not sure how well this works with WSL (AFAIK it might be possible to run NixOS in WSL but I have no idea how things currently look) so I'm not sure how useful it would actually be.
Anyway, would be best if a Windows user contributes that part as I haven't touched a Windows system in years and couldn't even test/verify if it actually works.
