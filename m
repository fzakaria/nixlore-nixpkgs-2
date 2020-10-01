From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.0.0b12 -> 1.0.0
Date: Thu, 01 Oct 2020 04:25:48 +0000
Message-ID: <99213.rc497976520@nixpkgs.nixlore.dev>
In-Reply-To: <99213.patch.abfbca91e70e@nixpkgs.nixlore.dev>
References: <99213@nixpkgs.nixlore.dev> <99213.patch.abfbca91e70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99213#discussion_r497976520
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -1,19 +1,29 @@
> -{ stdenv, buildPythonPackage, fetchFromGitHub
> -, substituteAll, gdb
> -, colorama, django, flask, gevent, psutil, pytest
> -, pytest-timeout, pytest_xdist, requests
> +{ stdenv

Same recommendation as in #99216, loose the stdenv.lib indirection.

```suggestion
{ lib
```
