From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:00:19 +0000
Message-ID: <149532.rc771844434@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844434
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -1,30 +1,54 @@
> -{ config, lib, pkgs, extendModules, noUserModules, ... }:
> +{ config, lib, options, pkgs, baseModules, extraModules, modules, modulesPath, utils, ... }:

Extremely minor nit, but since `config` and `options` are created in sequence in most modules (e.g. `config = {};` and then `options = {}`), and since I'd put `utils` and `modules` as the same "priority" as `config`, `options`, etc (mostly just because they're all lowercase, not snake case)...:

```suggestion
{ config, options, lib, pkgs, utils, modules, baseModules, extraModules, modulesPath, ... }:
```
