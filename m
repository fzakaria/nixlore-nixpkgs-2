From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.devolo-home-control-api: fix version number
Date: Tue, 08 Feb 2022 20:17:54 +0000
Message-ID: <158658.rc802023852@nixpkgs.nixlore.dev>
In-Reply-To: <158658.rc801909182@nixpkgs.nixlore.dev>
References: <158658@nixpkgs.nixlore.dev> <158658.rc801909182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158658#discussion_r802023852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devolo-home-control-api/default.nix b/pkgs/development/python-modules/devolo-home-control-api/default.nix
> @@ -36,7 +36,10 @@ buildPythonPackage rec {
>      # setup.py is not able to detect the version with setuptools_scm
>      substituteInPlace setup.py \
>        --replace "setuptools_scm" "" \
> -      --replace 'use_scm_version=True' 'use_scm_version="${version}"'
> +      --replace 'use_scm_version=True' 'version="${version}"'
> +
> +    substituteInPlace devolo_home_control_api/__init__.py \
> +      --replace '"0.0.0"' '"${version}"'

yeah, changed that.
