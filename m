From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-sdk: remove samples
Date: Sun, 31 May 2020 06:12:24 +0000
Message-ID: <89223.rc432913664@nixpkgs.nixlore.dev>
In-Reply-To: <89223.rc432877454@nixpkgs.nixlore.dev>
References: <89223@nixpkgs.nixlore.dev> <89223.rc432877454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89223#discussion_r432913664
X-GitHub-Login: doronbehar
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

With all due respect to user configs, my personal opinion is that checks should be enabled by default where they don't fail - it helps detecting issues in updates by @r-ryantm where one may feel lazy to try to catch any by actually using the package they updated, especially if it's a library. I think also that committers like checks to be run if they are available and they don't fail. That's why it is enabled by default in the Python's ecosystem and they've even went as far as requesting contributors to add import tests if no tests are available by upstream ( `pythonImportsCheck`).

I once added a superficial check for a package I maintain at: https://github.com/NixOS/nixpkgs/pull/87734/files so that I'd be able to spare my self the need to check it myself upon updates.

But anyway, that's your choice. Let's hope your PR will even get _any_ attention as it seems like hard times lately with the amount of time committers have to put into Nixpkgs :).
