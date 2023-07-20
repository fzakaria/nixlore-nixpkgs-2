From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Thu, 20 Jul 2023 09:57:55 +0000
Message-ID: <244461.rc1269233096@nixpkgs.nixlore.dev>
In-Reply-To: <244461.rc1269214706@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.rc1269214706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1269233096
X-GitHub-Login: reckenrode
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

The patch uses `pytest.mark.skipif` conditional on platform, but if it’s also conditional in the derivation, that’s fine. That was just raised as a concern in the review of the other PR.
