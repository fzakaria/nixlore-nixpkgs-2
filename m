From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Tue, 09 Nov 2021 21:52:53 +0000
Message-ID: <128145.rc746075246@nixpkgs.nixlore.dev>
In-Reply-To: <128145@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r746075246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder
> +, aiohttp, webargs, fetchFromGitHub, callPackage, pytest
> +}:
> +
> +let
> +  apispec3 = callPackage ../apispec/3.nix {};
> +  jinja2 = callPackage ../jinja2/2.nix {};
> +in

This is sadly not allowed in python-modules because if you have two versions of the same package in one environment python will fall more or less apart. This is a limitation of python, not nix. 

This is no a problem if you move it out of pythonPackages into the package where it is used.
