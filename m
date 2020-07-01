From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.2 -> 3.3.1
Date: Wed, 01 Jul 2020 14:44:00 +0000
Message-ID: <91926.rc448413838@nixpkgs.nixlore.dev>
In-Reply-To: <91926.rc448370097@nixpkgs.nixlore.dev>
References: <91926@nixpkgs.nixlore.dev> <91926.rc448370097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91926#discussion_r448413838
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

I'm not terribly familiar with GTK, but I've dealt a little w/ pyqt5 in the past.

At a guess, the scripts need to be wrapped with the ``wrapQtAppsHook``, but a little bit of trickery is actually needed to run Qt apps with python (i.e. for testing this package).
* Example program (not python): https://github.com/NixOS/nixpkgs/pull/89345/files
* Nix Manual: https://nixos.org/nixpkgs/manual/#sec-language-qt. Note this callout on Python apps: 

> Note: wrapQtAppsHook ignores files that are non-ELF executables. This means that scripts won't be automatically wrapped so you'll need to manually wrap them as previously mentioned. An example of when you'd always need to do this is with Python applications that use PyQT.

Note about GTK: I've had lots of GTK errors thrown (and programs not launch) when trying to run GTK apps on Ubuntu, when the same app works on NixOS. So your OS could be part of the issue.
