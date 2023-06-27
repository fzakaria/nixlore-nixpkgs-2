From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygsl: init at 2.3.3
Date: Tue, 27 Jun 2023 10:09:26 +0000
Message-ID: <238058.rc1243492399@nixpkgs.nixlore.dev>
In-Reply-To: <238058.rc1243484634@nixpkgs.nixlore.dev>
References: <238058@nixpkgs.nixlore.dev> <238058.rc1243484634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238058#discussion_r1243492399
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
> @@ -0,0 +1,48 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

Should the examples in the "Handling dependencies" section of the Python chapter in the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/) then also be changed?

> Occasionally you have also system libraries to consider. E.g., lxml provides Python bindings to libxml2 and libxslt. These libraries are only required when building the bindings and are therefore added as buildInputs.
>
> ```nix
> { lib
> , pkgs
> , buildPythonPackage
> , fetchPypi
> }:
> 
> buildPythonPackage rec {
>   pname = "lxml";
>   version = "3.4.4";
>   format = "setuptools";
> 
>   src = fetchPypi {
>     inherit pname version;
>     hash = "sha256-s9NiusRxFydHzaNRMjjxFcvWxfi45jGb9ql6eJJyQJk=";
>   };
> 
>   buildInputs = [
>     pkgs.libxml2
>     pkgs.libxslt
>   ];
> ```
