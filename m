From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Mon, 01 Jun 2020 16:15:40 +0000
Message-ID: <89248.rc433340630@nixpkgs.nixlore.dev>
In-Reply-To: <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433340630
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage, pythonPackages }:

This is in the python-modules dir, where most python dependencies should be explicitly declared as arguments.
So with formatting and this change, it should look something like...
```suggestion
{ stdenv
, fetchFromGitHub
, buildPythonPackage
, pytest
, inflection
, factory_boy
...
}:
```
