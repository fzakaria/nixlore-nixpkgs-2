From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Thu, 20 Jul 2023 10:30:44 +0000
Message-ID: <244461.rc1269266627@nixpkgs.nixlore.dev>
In-Reply-To: <244461.rc1269214706@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.rc1269214706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1269266627
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -56,16 +56,14 @@ in buildPythonPackage (rec {
>      # Patching of numpy.distutils is needed to prevent it from undoing the
>      # patch to distutils.
>      ./numpy-distutils-C++.patch
> -  ]
> -  ++ lib.optionals stdenv.cc.isClang [
> +

Uh, I suppose Sandro meant the bug where I left all patches inside `lib.optionals python.hasDistutilsCxxPatch` 🤦🏽
