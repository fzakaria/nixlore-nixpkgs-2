From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jax: 0.2.28 -> 0.3.0
Date: Sat, 12 Feb 2022 21:59:55 +0000
Message-ID: <159099.rc805208999@nixpkgs.nixlore.dev>
In-Reply-To: <159099.patch.e663c6026553@nixpkgs.nixlore.dev>
References: <159099@nixpkgs.nixlore.dev> <159099.patch.e663c6026553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159099#discussion_r805208999
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -108,7 +108,8 @@ let
>        libjpeg_turbo
>        numpy
>        pkgs.flatbuffers
> -      pkgs.protobuf
> +      # See https://github.com/google/jax/issues/9534.
> +      pkgs.protobuf3_12

Note this will result in different `protobuf` version pulled in compared to TensorFlow build (which currently uses just `protobuf`, IIUC that maps ATM to `protobuf3_19`?) and other packages that potentially use `protobuf` in the same Python program.

I don't know whether that's going to be an issue, but won't be surprised if so. IIUC current Python `protobuf` build uses C++ implementation of `protobuf`, which means that depending on the order of imports in Python program the first `.so` library of `protobuf` pulled in is going to be used by Python `protobuf` implementation with potentially different API / ABI expectations.

The alternatives include trying to patch out the error as suggested in the issue above (did that actually work or were there other complications?) or using static version of `protobuf` to ensure there's no `.so` libraries conflict.
