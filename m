From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.angr: 9.0.6281 -> 9.0.6790 and dependencies
Date: Wed, 21 Apr 2021 22:48:04 +0000
Message-ID: <119894.rc617943063@nixpkgs.nixlore.dev>
In-Reply-To: <119894.rc616878942@nixpkgs.nixlore.dev>
References: <119894@nixpkgs.nixlore.dev> <119894.rc616878942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119894#discussion_r617943063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyvex_c/Makefile \
> -      --replace "CC=gcc" "CC=${stdenv.cc.targetPrefix}cc"
> +      --replace "CC?=gcc" "CC=${stdenv.cc.targetPrefix}cc"

Updated to use env variable now. Thanks for the feedback.
