From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pep8-naming: fix tests
Date: Wed, 07 Jul 2021 03:51:57 +0000
Message-ID: <129486.rc665019909@nixpkgs.nixlore.dev>
In-Reply-To: <129486.rc664967723@nixpkgs.nixlore.dev>
References: <129486@nixpkgs.nixlore.dev> <129486.rc664967723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129486#discussion_r665019909
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
> @@ -12,10 +16,27 @@ buildPythonPackage rec {
>      sha256 = "0937rnk3c2z1jkdmbw9hfm80p5k467q7rqhn6slfiprs4kflgpd1";
>    };
>  
> +  patches = [

Please read your build logs more carefully. The prospector package is in a broken state and overwrites pep8-naming. Even after fixing that overwrite it is still broken, because it requires more pinning to make it work.

```
ERROR: Could not find a version that satisfies the requirement pylint-django==2.0.12 (from prospector)
ERROR: No matching distribution found for pylint-django==2.0.12
```
