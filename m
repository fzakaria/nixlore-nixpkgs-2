From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.block-io: fix build
Date: Tue, 20 Oct 2020 05:19:11 +0000
Message-ID: <100768.rc508215385@nixpkgs.nixlore.dev>
In-Reply-To: <100768.rc506968749@nixpkgs.nixlore.dev>
References: <100768@nixpkgs.nixlore.dev> <100768.rc506968749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100768#discussion_r508215385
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

no, an error will be thrown on `base58` when evaluating, thus making this fail evaluation.
