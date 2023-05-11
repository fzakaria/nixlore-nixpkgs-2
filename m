From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.find-libpython: init at 0.3.0
Date: Thu, 11 May 2023 04:12:11 +0000
Message-ID: <231183.rc1190615035@nixpkgs.nixlore.dev>
In-Reply-To: <231183.rc1190611939@nixpkgs.nixlore.dev>
References: <231183@nixpkgs.nixlore.dev> <231183.rc1190611939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231183#discussion_r1190615035
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/find-libpython/default.nix b/pkgs/development/python-modules/find-libpython/default.nix
> @@ -0,0 +1,23 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "find_libpython";

Ah, this came from the tarball link on PyPI:
https://files.pythonhosted.org/packages/c9/63/b4f491de10183ef3af395d8abd68d01be6f019b22a89a064b5437f65135c/find_libpython-0.3.0.tar.gz
which is *not* normalized.

But I see I can just not `inherit pname` for the `src` definition.
