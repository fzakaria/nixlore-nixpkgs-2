From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mplfinance: init at 0.12.7a7
Date: Thu, 18 Mar 2021 10:57:56 +0000
Message-ID: <116728.rc596749883@nixpkgs.nixlore.dev>
In-Reply-To: <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
References: <116728@nixpkgs.nixlore.dev> <116728.patch.73d48a13bde0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116728#discussion_r596749883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplfinance/default.nix b/pkgs/development/python-modules/mplfinance/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, matplotlib, pandas, pytest, tox }:
> +
> +buildPythonPackage rec {
> +  pname = "mplfinance";
> +  version = "0.12.7a7";
> +
> +  propagatedBuildInputs = [ matplotlib pandas ];
> +  checkInputs = [ pytest tox ];

Using pytestCheckHook is preferred over relying on setuptools.
