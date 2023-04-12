From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Wed, 12 Apr 2023 21:04:17 +0000
Message-ID: <225661.rc1164652639@nixpkgs.nixlore.dev>
In-Reply-To: <225661.rc1164599658@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.rc1164599658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164652639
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

Jaxlib's Bazel BUILD ignores the libstdc++ that our stdenv propagates as build inputs. Worse yet, their BUILD needs `ar` and `cc` to be located in the same directory, so we need that `symlinkJoin`, and we need to pass its path in some build flags. This has been in the derivation for a while and I don't think we have a way of removing it without contacting upstream

I remember that overriding `buildBazelPackage` for tensorflow did actually work, and I would guess the reason we don't do that for jaxlib is because we tried and it didn't work out. I'll give another try though, thanks!
