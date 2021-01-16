From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: do not propagate flake8
Date: Sat, 16 Jan 2021 09:53:42 +0000
Message-ID: <109501.rc558833746@nixpkgs.nixlore.dev>
In-Reply-To: <109501.patch.24a4bbf2ead1@nixpkgs.nixlore.dev>
References: <109501@nixpkgs.nixlore.dev> <109501.patch.24a4bbf2ead1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109501#discussion_r558833746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
> @@ -69,7 +69,9 @@ buildPythonPackage rec {
>      "test_numpy_hover"
>    ] ++ stdenv.lib.optional isPy27 "test_flake8_lint";
>  
> -  propagatedBuildInputs = [ setuptools jedi pluggy future python-jsonrpc-server flake8 ujson ]
> +  buildInputs = [ flake8 ];
> +
> +  propagatedBuildInputs = [ setuptools jedi pluggy future python-jsonrpc-server ujson ]
>      ++ stdenv.lib.optional (withProvider "autopep8") autopep8

stdenv.lib is no longer recommended to use and should be replaced with lib. Could you change this?
