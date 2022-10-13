From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 22.1.7 -> 22.2.1
Date: Thu, 13 Oct 2022 19:05:40 +0000
Message-ID: <195687.rc995019220@nixpkgs.nixlore.dev>
In-Reply-To: <195687.rc993696550@nixpkgs.nixlore.dev>
References: <195687@nixpkgs.nixlore.dev> <195687.rc993696550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195687#discussion_r995019220
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -5,9 +5,10 @@
>  , llvmPackages, libffi, libomxil-bellagio, libva-minimal
>  , libelf, libvdpau
>  , libglvnd, libunwind
> -, vulkan-loader
> +, vulkan-loader, glslang
>  , galliumDrivers ? ["auto"]
>  , vulkanDrivers ? ["auto"]
> +, videoCodecs ? [ "h264dec" "h264enc" "h265dec" "h265enc" "vc1dec" ]

Ok, changed it and tested:

```console
╰─λ nix show-derivation /nix/store/a8y7r8znql25ciggwnr36wfkr6s0npy7-mesa-22.2.1 | grep video-codecs
      "mesonFlags": "--sysconfdir=/etc --datadir=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/share -Db_ndebug=true -Ddisk-cache-key=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl -Ddri-search-path=/run/opengl-driver/lib/dri -Dplatforms=x11,wayland -Dgallium-drivers=auto -Dvulkan-drivers=auto -Ddri-drivers-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib/dri -Dvdpau-libs-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib/vdpau -Dxvmc-libs-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib -Domx-libs-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib/bellagio -Dva-libs-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib/dri -Dd3d-drivers-path=/1p01gca5sbycqppj5miqcqkdbxmsxbyqz0kny70xb8f4w045gkkl/lib/d3d -Dgallium-nine=true -Dosmesa=true -Dmicrosoft-clc=disabled -Dgbm-backends-path=/run/opengl-driver/lib/gbm:/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/gbm -Dglvnd=true -Dgallium-opencl=icd -Dclang-libdir=/nix/store/h9j5vwgnar4w3ipyp3dcc5yhqq0nvj3a-clang-14.0.6-lib/lib -Dvideo-codecs=h264dec,h264enc,h265dec,h265enc,vc1dec",
```
