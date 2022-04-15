From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 19:42:12 +0000
Message-ID: <168748.rc851458404@nixpkgs.nixlore.dev>
In-Reply-To: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851458404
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

I'm just going to build and test pytorch with this.
We can remove this later when autoPatchelf UX allows that
