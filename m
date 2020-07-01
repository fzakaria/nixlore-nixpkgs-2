From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.2 -> 3.3.1
Date: Wed, 01 Jul 2020 14:26:20 +0000
Message-ID: <91926.rc448401394@nixpkgs.nixlore.dev>
In-Reply-To: <91926.rc448370097@nixpkgs.nixlore.dev>
References: <91926@nixpkgs.nixlore.dev> <91926.rc448370097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91926#discussion_r448401394
X-GitHub-Login: jojosch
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

Implemented these changes. But now i'm back with my problem regarding missing GUI dependencies (see my initial PR which added `pywebview` as a dependency for `jellyfin-mpv-shim`: https://github.com/NixOS/nixpkgs/pull/81817#issuecomment-597247695).

Are you familiar on how to properly add the various dependencies (QT/GTK/...) and maybe give me some hints? 

I tried adding e.g. `pyqt5` to the inputs list but the tests still complained about `ModuleNotFoundError: No module named 'PyQt5'` and so on.
