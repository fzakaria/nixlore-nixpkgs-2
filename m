From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sun, 05 Sep 2021 16:46:56 +0000
Message-ID: <136402.rc702449323@nixpkgs.nixlore.dev>
In-Reply-To: <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r702449323
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -116,6 +117,10 @@ self = stdenv.mkDerivation {
>      "-Dgallium-nine=${boolToString enableGalliumNine}" # Direct3D in Wine
>      "-Dosmesa=${boolToString enableOSMesa}" # used by wine
>      "-Dmicrosoft-clc=disabled" # Only relevant on Windows (OpenCL 1.2 API on top of D3D12)
> +
> +    # OpenCL
> +    "-Dgallium-opencl=icd" # Enable the gallium OpenCL frontend
> +    "-Dclang-libdir=${llvmPackages.clang-unwrapped.lib}/lib"
>    ] ++ optionals stdenv.isLinux [

maybe opencl stuff a bit below, under `isLinux`?
