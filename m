From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Wed, 09 Jun 2021 11:53:10 +0000
Message-ID: <125404.rc648227920@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc646027939@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc646027939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r648227920
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi, isPy3k, pythonPackages }:
> +
> +buildPythonPackage rec {
> +  pname = "mailsuite";
> +  version = "1.6.1";
> +
> +  disabled = !isPy3k;

That doesn't seem to be correct.
```
$ nix-build . -A pythonPackages.parsedmarc
error: parsedmarc-6.12.0 not supported for interpreter python2.7
```
Also, the comment at the top of `python2-packages.nix` says that they're overlayed on top of the Python 3 packages:
```
# Extension with Python 2 packages that is overlayed on top
# of the Python 3 packages set. This way, Python 2+3 compatible
# packages can still be used.
```
