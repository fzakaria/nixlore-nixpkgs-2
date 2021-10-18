From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: include /run/opengl-driver/lib in gbm path
Date: Mon, 18 Oct 2021 11:10:04 +0000
Message-ID: <141768.rc730813161@nixpkgs.nixlore.dev>
In-Reply-To: <141768.rc730146537@nixpkgs.nixlore.dev>
References: <141768@nixpkgs.nixlore.dev> <141768.rc730146537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141768#discussion_r730813161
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

I left notes here, after getting Sway actually working: https://github.com/nix-community/nixpkgs-wayland/issues/312

The gist is, you need this PR, you need to symlink {some_gbm_loader_search_dir}/nvidia-drm_gbm.so -> libnviida-allocator.so, and then things can have a shot at working. If you look at my notes and my nixpkgs branch and nvidia commits, it should be clear(er).
