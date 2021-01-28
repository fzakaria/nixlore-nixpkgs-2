From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chainer: 6.5.0 -> 7.7.0
Date: Thu, 28 Jan 2021 16:17:13 +0000
Message-ID: <111021.rc566222631@nixpkgs.nixlore.dev>
In-Reply-To: <111021.patch.c355637b4f18@nixpkgs.nixlore.dev>
References: <111021@nixpkgs.nixlore.dev> <111021.patch.c355637b4f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111021#discussion_r566222631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
> @@ -35,7 +30,7 @@ buildPythonPackage rec {
>  
>    # avoid gpu tests
>    checkPhase = ''
> -    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy'
> +    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy and not ideep'

Please use pytestCheckHook and disabledTests.
