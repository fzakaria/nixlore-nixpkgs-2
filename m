From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 17:14:23 +0000
Message-ID: <139542.rc716234219@nixpkgs.nixlore.dev>
In-Reply-To: <139542.patch.4227daf9f04d@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.patch.4227daf9f04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716234219
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonApplication, fetchPypi, pkgs }:

~We don't tend to take `pkgs` in as an argument if we can help it. It might be best to accept `python3Packages`, from which you can obtain `python3Packages.buildPythonApplication` and the python packages you need.~

From within `python-packages.nix`, you can just use the names of other python packages as arguments and `python-packages.nix` will just supply matching packages for whatever version of python it's being built against.
