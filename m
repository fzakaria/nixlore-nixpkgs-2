From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.angr: 9.0.6281 -> 9.0.6790 and dependencies
Date: Tue, 20 Apr 2021 17:05:01 +0000
Message-ID: <119894.rc616878942@nixpkgs.nixlore.dev>
In-Reply-To: <119894.patch.2440917f0fcc@nixpkgs.nixlore.dev>
References: <119894@nixpkgs.nixlore.dev> <119894.patch.2440917f0fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119894#discussion_r616878942
X-GitHub-Login: SuperSandro2000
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

We could also set the CC env now.
