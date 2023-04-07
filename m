From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib-build: share fetch derivation between different build derivations
Date: Fri, 07 Apr 2023 15:45:16 +0000
Message-ID: <221390.rc1160789700@nixpkgs.nixlore.dev>
In-Reply-To: <221390.patch.c734173bee8c@nixpkgs.nixlore.dev>
References: <221390@nixpkgs.nixlore.dev> <221390.patch.c734173bee8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221390#discussion_r1160789700
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -169,83 +212,54 @@ let
> [...]
> +      TF_SYSTEM_LIBS = lib.concatStringsSep "," tf_system_libs;
> +      # we have to force @mkl_dnn_v1 since it's not needed on darwin
> +      bazelTargets = bazelTargets ++ [ "@mkl_dnn_v1//:mkl_dnn" ];
> +      bazelFlags = bazelFlags ++ [
> +        "--config=avx_posix"
> +      ] ++ lib.optionals cudaSupport [
> +        # ideally we'd add this unconditionally too, but it doesn't work on darwin
> +        # we make this conditional instead of the system, so that the hash for both the cuda and the non-cuda deps

```suggestion
        # we make this conditional on `cudaSupport` instead of the system, so that the hash for both the cuda and the non-cuda deps
```
