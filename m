From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 12:57:49 +0000
Message-ID: <151909.rc775007632@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774888371@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774888371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775007632
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +        sed -i 's@-lprotobuf@-l:libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> +        sed -i 's@-lprotoc@-l:libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> +      '' + lib.optionalString cudaSupport ''
> +        patchShebangs ../output/external/org_tensorflow/third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc.tpl
> +      '';
> +
> +      installPhase = ''
> +        ./bazel-bin/build/build_wheel --output_path=$out --cpu=${stdenv.hostPlatform.linuxArch}

I highly doubt any of this will work with cross-compilation - last time I checked (admittedly, a long time ago - maybe now it's better) Bazel itself didn't cross-compile correctly in nixpkgs. You're right that `hostPlatform` should be `targetPlatform`, though - changed.
