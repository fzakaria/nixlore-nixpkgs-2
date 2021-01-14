From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mesa: 20.3.5 -> 21.0.1
Date: Thu, 14 Jan 2021 12:31:33 +0000
Message-ID: <109319.rc557361342@nixpkgs.nixlore.dev>
In-Reply-To: <109319.rc556832197@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev> <109319.rc556832197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319#discussion_r557361342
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

Seems like it implements the OpenCL 1.2 API on top of D3D12: https://github.com/microsoft/OpenCLOn12 and https://www.collabora.com/news-and-blog/news-and-events/introducing-opencl-and-opengl-on-directx.html.

So I guess right now it is only relevant for Windows (/ DirectX) and we can safely disable it (Nix on Windows users could still enable it later if the need arises). Maybe in the future the OpenCL -> NIR part can be reused for Linux (i.e. offering an alternative to the NIR (new internal representation for the Mesa shader compiler) -> DXIL (DirectX Intermediate Language) step).
