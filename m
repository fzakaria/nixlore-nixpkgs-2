From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-sdk: remove samples
Date: Sun, 31 May 2020 04:01:54 +0000
Message-ID: <89223.rc432907397@nixpkgs.nixlore.dev>
In-Reply-To: <89223.rc432877454@nixpkgs.nixlore.dev>
References: <89223@nixpkgs.nixlore.dev> <89223.rc432877454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89223#discussion_r432907397
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-sdk/default.nix b/pkgs/development/libraries/intel-media-sdk/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, fetchurl, autoPatchelfHook, cmake, pkgconfig, libdrm, libpciaccess
> -, libva , libX11, libXau, libXdmcp, libpthreadstubs
> -}:
> +{ stdenv, fetchurl, cmake, pkgconfig, gtest, libdrm, libpciaccess, libva
> +, libX11 , libXau, libXdmcp, libpthreadstubs
> +, doCheck ? true }:

`doCheck` is necessary so that I can tell cmake to not build the tests if it's `false`. Otherwise, the build would fail because dependencies from `checkInputs` would be ignored in this situation.

To ensure consistent behavior while allowing the builds to succeed, I have changed  `doCheck` to respect the value of `config.doCheckByDefault`.
