From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sun, 05 Sep 2021 20:49:44 +0000
Message-ID: <136402.rc702475142@nixpkgs.nixlore.dev>
In-Reply-To: <136402.rc702473600@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.rc702473600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r702475142
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -175,6 +181,17 @@ self = stdenv.mkDerivation {
> [...]
> +    mv -t "$opencl/lib/"     \
> +      $out/lib/gallium-pipe   \
> +      $out/lib/libMesaOpenCL*
> +
> +    # We construct our own .icd file that contains an absolute path.
> +    rm -r $out/etc/OpenCL
> +    mkdir -p $opencl/etc/OpenCL/vendors/
> +    echo $opencl/lib/libMesaOpenCL.so > $opencl/etc/OpenCL/vendors/mesa.icd

Yes, this worked when I tested it. The [NixOS manual](https://nixos.org/manual/nixos/stable/index.html#sec-gpu-accel-opencl) mentions `hardware.opengl.extraPackages` (which get linked to `/run/opengl-driver`) as a way for installing OpenCL ICDs, so that seems to be the intended path for them.
