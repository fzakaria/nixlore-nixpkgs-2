From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: /run/opengl-driver in gbm-backend-paths
Date: Wed, 10 Nov 2021 21:07:38 +0000
Message-ID: <145319.rc746985986@nixpkgs.nixlore.dev>
In-Reply-To: <145319.rc746952054@nixpkgs.nixlore.dev>
References: <145319@nixpkgs.nixlore.dev> <145319.rc746952054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145319#discussion_r746985986
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -129,6 +129,9 @@ self = stdenv.mkDerivation {
>      "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
>      "-Dosmesa=${boolToString enableOSMesa}" # used by wine
>      "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
> +
> +    # To enable non-mesa gbm backends to be found (e.g. Nvidia)
> +    "-Dgbm-backends-path=${libglvnd.driverLink}/lib/gbm:${placeholder "out"}/lib/gbm"

May increase closure size unnecessarily on darwin, would be my guess?
