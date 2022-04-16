From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sat, 16 Apr 2022 05:02:18 +0000
Message-ID: <168748.rc851586552@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851458404@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851458404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851586552
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -66,20 +75,18 @@ in stdenv.mkDerivation {
> [...]
> -  # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
> -  # See the explanation in addOpenGLRunpath.
> +  # Otherwise autoPatchelf forgets $ORIGIN
>    postFixup = ''
> -    for lib in $out/lib/lib*.so; do
> -      addOpenGLRunpath $lib
> -    done
> +    patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so

To be clear: my assumption here was that it's always `libcudnn.so` importing other libraries in `$out/lib`, and not the other way around. Only `libcudnn.so` ends up with `$out/lib` in its runpath. Before the PR all of the libraries knew about `$out/lib`, but that may have been redundant.

The test verifies this assumption in a very simplistic setting, but I'm confident enough that this doesn't break things
