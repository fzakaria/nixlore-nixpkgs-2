From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 10:16:34 +0000
Message-ID: <137069.rc705191573@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705191573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -387,13 +399,14 @@ in buildPythonPackage {
> [...]
>  
> -  nativeBuildInputs = lib.optional cudaSupport addOpenGLRunpath;
> -
>    postFixup = lib.optionalString cudaSupport ''
> +    # NOTE: Switch back to `addOpenGLRunpath "$lib"` and the built-in `patchelf`
> +    # once https://github.com/NixOS/patchelf/pull/256 is merged and released as
> +    # the default version in nixpkgs.
> +    patchelf=${patchelf}/bin/patchelf

Please use nativeBuildInputs.
