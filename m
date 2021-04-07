From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.24.1 -> 0.25.0
Date: Wed, 07 Apr 2021 14:04:05 +0000
Message-ID: <118729.rc608685521@nixpkgs.nixlore.dev>
In-Reply-To: <118729.patch.50977d75231c@nixpkgs.nixlore.dev>
References: <118729@nixpkgs.nixlore.dev> <118729.patch.50977d75231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118729#discussion_r608685521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -62,7 +62,12 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace setup.py --replace "'cmake!=3.17,!=3.17.0'," ""
> +    substituteInPlace setup.py \
> +      --replace "'cmake!=3.17,!=3.17.0'," "" \
> +      --replace "'pybind11', min_version='2.6'" "'pybind11'" \
> +      --replace "pybind11>=2.6" "pybind11" \
> +      --replace "scikit-build>=0.11.0" "scikit-build" \
> +      --replace "min_version='0.11.0'" ""
>    '';

Why got those dependencies removed?
