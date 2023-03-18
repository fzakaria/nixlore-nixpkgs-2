From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy3Packages.greenlet: Set null for pypi; pypy3Packages.six: Disable failing test
Date: Sat, 18 Mar 2023 14:23:38 +0000
Message-ID: <221792.rc1141026684@nixpkgs.nixlore.dev>
In-Reply-To: <221792.rc1141024906@nixpkgs.nixlore.dev>
References: <221792@nixpkgs.nixlore.dev> <221792.rc1141024906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221792#discussion_r1141026684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
> @@ -12,7 +12,6 @@ buildPythonPackage rec {
>    pname = "greenlet";
>    version = "2.0.2";
>    format = "setuptools";
> -  disabled = isPyPy; # builtin for pypy

Well, we could've kept it, but there is no point, since it won't be called from `pypy3Packages` anymore.
