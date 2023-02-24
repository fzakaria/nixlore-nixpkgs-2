From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 09:58:08 +0000
Message-ID: <216135.rc1116751526@nixpkgs.nixlore.dev>
In-Reply-To: <216135.rc1116359706@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.rc1116359706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1116751526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -1,5 +1,3 @@
> -#!/bin/sh
> -build=`nix-build -E "with import (fetchTarball "channel:nixpkgs-unstable") {}; python3.withPackages(ps: with ps; [ packaging requests toolz ])"`
> -python=${build}/bin/python
> -exec ${python} pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py $@
> -
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=channel:nixpkgs-unstable -i bash -p "python3.withPackages (ps: with ps; [ packaging requests ])" -p nix-prefetch-git

I wasn't on a PC when I wrote this but turns out it works.
