From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sun, 05 Sep 2021 20:34:23 +0000
Message-ID: <136402.rc702473600@nixpkgs.nixlore.dev>
In-Reply-To: <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r702473600
X-GitHub-Login: primeos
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

Did you test if this works? I guess this gets linked as `/run/opengl-driver/etc/OpenCL/vendors/mesa.icd` but I'm not sure if that path is searched and I haven't tested it yet.
