From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: include /run/opengl-driver/lib in gbm path
Date: Sat, 16 Oct 2021 07:20:26 +0000
Message-ID: <141768.rc730225432@nixpkgs.nixlore.dev>
In-Reply-To: <141768.rc730146537@nixpkgs.nixlore.dev>
References: <141768@nixpkgs.nixlore.dev> <141768.rc730146537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141768#discussion_r730225432
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -123,6 +123,9 @@ self = stdenv.mkDerivation {
>      "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
>      "-Dosmesa=${boolToString enableOSMesa}" # used by wine
>      "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
> +
> +    # To enable non-mesa gdm backends to be found (e.g. Nvidia)
> +    "-Dgbm-backends-path=/run/opengl-driver/lib:${placeholder "drivers"}/lib"

Unless there's a change somewhere else I haven't seen, the actual SO *isn't* being installed and the json file to utilize all of this isn't being installed... so... we still get to make this decision.

In my tree I was using a `gbm` subdir. It feels appropriate, similar to how mesa looks in the `dri` subdir in other scenarios.
