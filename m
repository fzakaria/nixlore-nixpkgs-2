From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 3.1.0
Date: Sun, 22 Nov 2020 12:19:23 +0000
Message-ID: <102552.rc528327288@nixpkgs.nixlore.dev>
In-Reply-To: <102552.rc528206040@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev> <102552.rc528206040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552#discussion_r528327288
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flood/default.nix b/pkgs/applications/networking/flood/default.nix
> @@ -0,0 +1,17 @@
> +{ pkgs, nodejs, nodePackages, stdenv, lib, ... }:
> +
> +let
> +  nodePackagesLocal = import ./node-composition.nix {

> like many things in node ecosystem this package dependencies are always changing

But if you were to just add `flood` to the shared node packages, `generate.sh` should just add whatever dependencies are required by `flood` specifically, while using shared dependencies if available, no?

I'm not actually very familiar with the Node part of Nixpkgs either, I just did this one PR where I merged a lot of Node PRs with merge conflicts. But here I see no reason why `flood` can't be handled like all other Node tools.

In fact this PR https://github.com/NixOS/nixpkgs/pull/86776/files seems to try to remove all those other `node-packages.json` files
