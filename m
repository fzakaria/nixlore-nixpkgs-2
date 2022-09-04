From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nose: fix cross-compiling
Date: Sun, 04 Sep 2022 16:52:34 +0000
Message-ID: <189601.rc962342179@nixpkgs.nixlore.dev>
In-Reply-To: <189601.patch.27ff1af1cbf2@nixpkgs.nixlore.dev>
References: <189601@nixpkgs.nixlore.dev> <189601.patch.27ff1af1cbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189601#discussion_r962342179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    preBuild = lib.optionalString
>        ((python.isPy3k or false) && (python.pname != "pypy3"))
>    ''
> -    2to3 -wn nose functional_tests unit_tests
> +    ${python.pythonForBuild}/bin/2to3 -wn nose functional_tests unit_tests

Wasn't 2to3 removed or was this only in setuptools?
