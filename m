From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.block-io: fix build
Date: Sat, 17 Oct 2020 18:09:02 +0000
Message-ID: <100768.rc506968749@nixpkgs.nixlore.dev>
In-Reply-To: <100768.patch.8ec7314a2447@nixpkgs.nixlore.dev>
References: <100768@nixpkgs.nixlore.dev> <100768.patch.8ec7314a2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100768#discussion_r506968749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, fetchPypi, buildPythonPackage, base58, ecdsa, pycryptodome, requests, six, setuptools }:
> +{ stdenv, fetchPypi, buildPythonPackage, base58, ecdsa, pycryptodome, requests, six, setuptools, isPy27 }:
>  
>  buildPythonPackage rec {
>    pname = "block-io";
>    version = "1.1.15";
> +  disabled = isPy27; # base58 dependency dropped python 2 support

please add this `disabled` clause to the base58 package, instead of this package please
