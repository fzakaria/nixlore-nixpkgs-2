From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gmplot: Init at 1.4.1
Date: Fri, 03 Dec 2021 03:39:05 +0000
Message-ID: <148373.rc761626182@nixpkgs.nixlore.dev>
In-Reply-To: <148373.patch.d2d21a1a4bcc@nixpkgs.nixlore.dev>
References: <148373@nixpkgs.nixlore.dev> <148373.patch.d2d21a1a4bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148373#discussion_r761626182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmplot/default.nix b/pkgs/development/python-modules/gmplot/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonApplication
> +, fetchFromGitHub
> +, requests
> +}:
> +
> +buildPythonApplication rec {

If this is meant to be imported, then please make it a package
```suggestion
buildPythonPackage rec {
```
However, If this is an actual application:

Do you mind adding the following to `pkgs/top-level/all-packages.nix`:
```
  <pkg-name> = with python3Packages; toPythonApplication <python-module>;
```
More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)
