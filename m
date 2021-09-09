From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 21:15:01 +0000
Message-ID: <137069.rc705703524@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc705191573@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc705191573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705703524
X-GitHub-Login: samuela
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

Tested and it works. Done in https://github.com/NixOS/nixpkgs/pull/137069/commits/fefedd02e6458ded537cfafa53f1fcdd5e5be076.
