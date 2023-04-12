From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:24:00 +0000
Message-ID: <225661.rc1164668038@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164599658@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164599658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164668038
X-GitHub-Login: SomeoneSerge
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

> Do both the regular stdenv and backendStdenv need to be present when building with CUDA support?

No, they don't, we could as well override `buildBazelPackage`. Just that it would be a no-op: bazel will use cc from the symlinkJoin, because some project-specific variable points at it
