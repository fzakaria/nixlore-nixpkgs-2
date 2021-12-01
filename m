From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-python: fix configure dependency on python3
Date: Wed, 01 Dec 2021 21:18:50 +0000
Message-ID: <148193.rc760578047@nixpkgs.nixlore.dev>
In-Reply-To: <148193.patch.02b507e0dc05@nixpkgs.nixlore.dev>
References: <148193@nixpkgs.nixlore.dev> <148193.patch.02b507e0dc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148193#discussion_r760578047
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchPypi, buildPythonPackage, python, pkg-config, dbus, dbus-glib, isPyPy
> -, ncurses, pygobject3, isPy3k }:
> +, ncurses, pygobject3, isPy3k, python3 }:

Don't pass in `python3`, as that is the top-level `python3` and not the python of the package set. Actually, you already use `python.version` so this parameter is now unused.
