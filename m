From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.2 -> 3.3.1
Date: Wed, 01 Jul 2020 13:39:32 +0000
Message-ID: <91926.rc448370097@nixpkgs.nixlore.dev>
In-Reply-To: <91926.patch.aad50c6f24c8@nixpkgs.nixlore.dev>
References: <91926@nixpkgs.nixlore.dev> <91926.patch.aad50c6f24c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91926#discussion_r448370097
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -1,14 +1,15 @@
> -{ lib, buildPythonPackage, fetchFromGitHub }:
> +{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder }:
>  
>  buildPythonPackage rec {
>    pname = "pywebview";
> -  version = "3.2";
> +  version = "3.3.1";
> +  disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.5";
```
It sounds like this package will technically work on python3.5 & python3.6 (it's tested on Travis against 3.5), it just needs an extra package (that's what the error meant). Here are the modifications you'll need to make:

* [x] Add ``importlib-resources`` argument to the top
* [x] Add ``propagatedBuildInputs = lib.optionals (pythonOlder "3.7") [importlib-resources];`` at the level of ``src``
