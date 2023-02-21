From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 14:31:39 +0000
Message-ID: <216991.rc1113145428@nixpkgs.nixlore.dev>
In-Reply-To: <216991.rc1111581015@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.rc1111581015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1113145428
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

The default compiler version is not supported. See https://github.com/NixOS/nixpkgs/pull/215689#issuecomment-1435060127

Build did not fail tho.

GCC 9 is the latest supported version, so i thought we should use that.
Not sure how to handle clang here.

I don't know how this is usually handled in nixpkgs. It's the first time i have to deal with this.
