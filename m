From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:51:24 +0000
Message-ID: <225661.rc1164686409@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164599658@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164599658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164686409
X-GitHub-Login: samuela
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

> I would guess the reason we don't do that for jaxlib is because we tried and it didn't work out.

I'm not aware of any attempts using CMake for jaxlib, but it's possible that someone tried it and never submitted a PR. I'm hesitant to veer too far off upstream's build system, but upstream might actually be sympathetic to a CMake build as well.
