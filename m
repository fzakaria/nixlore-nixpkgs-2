From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 20:10:22 +0000
Message-ID: <216991.rc1113520880@nixpkgs.nixlore.dev>
In-Reply-To: <216991.rc1111581015@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.rc1111581015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1113520880
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,85 @@
> [...]
> +, gcc9Stdenv
> +, fetchurl
> +, fetchFromGitHub
> +, fixDarwinDylibNames
> +}:
> +
> +let
> +  stdenv = gcc9Stdenv;

@chuangzhu said "GCC 12 isn't supported in v2021.8.0" so the obvious solution for me was to use the supported compiler, for both packages.

If it's consensus we can ignore upstream support status and better use the default version, we can try to get it working. I appreciate your help! I'm usually not dealing with such low level problems.

@trofi thanks for the explanation!
