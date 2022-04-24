From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 18:33:24 +0000
Message-ID: <170113.rc857163233@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156221@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857163233
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, ninja
> +, python
> +, scikit-build
> +, pytest
> +, numpy
> +}:
> +
> +stdenv.mkDerivation rec {

I'm saying this because I have previously tried to use buildPythonPackage, but it assumes there is a setup.py, which in this case is called by the cmake builder and it is not in the root of the repo. I had to explicitly write the buildPhase and installPhase and it still didn't work, using the stdenv and using the toPython function solved the problem.

This is similar to what is done in the [pyside2](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/python-modules/pyside2/default.nix#L36) derivation.
