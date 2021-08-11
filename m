From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-filter-subpackage: move pytestCheckHook to checkInputs
Date: Wed, 11 Aug 2021 14:14:47 +0000
Message-ID: <133497.rc686873911@nixpkgs.nixlore.dev>
In-Reply-To: <133497@nixpkgs.nixlore.dev>
References: <133497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133497#discussion_r686873911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-astropy/default.nix b/pkgs/development/python-modules/pytest-astropy/default.nix
> @@ -39,6 +39,7 @@ buildPythonPackage rec {
>  
>    # pytest-astropy is a meta package and has no tests
>    doCheck = false;
> +  dontUsePytestCheck = true;

This shouldn't be required and shows us that some dependency is propagating pytestCheckHook.
