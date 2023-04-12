From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 20:11:43 +0000
Message-ID: <225661.rc1164599658@nixpkgs.nixlore.dev>
In-Reply-To: <225661.patch.8fd02ce2c20b@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.patch.8fd02ce2c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164599658
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -81,7 +81,7 @@ let
>    cudatoolkit_cc_joined = symlinkJoin {
>      name = "${cudatoolkit.cc.name}-merged";
>      paths = [
> -      cudatoolkit.cc
> +      backendStdenv.cc
>        binutils.bintools # for ar, dwp, nm, objcopy, objdump, strip
>      ];
>    };

Please forgive my ignorance: is there a reason a second cc is included in the package when `cudaSupport` is enabled instead of overriding the `stdenv` `buildBazelPackage`'s `bazel` uses to _be_ `backendStdenv`?

Do both the regular `stdenv` and `backendStdenv` need to be present when building with CUDA support?
