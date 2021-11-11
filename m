From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Thu, 11 Nov 2021 12:23:20 +0000
Message-ID: <128145.rc747455195@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc746075246@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc746075246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r747455195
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

The problem is that if we create a python environment with two different versions of jinja and apispec things will fall apart because Python can't handle that. This needs to be done in tribbler itself but the files can be under python-modules as long as they are not references from there.
