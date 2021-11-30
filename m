From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Tue, 30 Nov 2021 13:01:39 +0000
Message-ID: <146011.rc759255363@nixpkgs.nixlore.dev>
In-Reply-To: <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r759255363
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> +{ config, lib, pkgs, ... }:
> +with lib;
> +
> +let
> +  statefulCfgFile = "/etc/nncp.secrets";

Whenever I see `stateful` and `/etc` I wonder if there is a different way to do things - a way that better represents nix philosophies.

Maybe we should create a `secretsFile` option with `type = with types; nullOr path;` which `default`s to `null`. If the sysadmin provides a file then we use it, otherwise we generate our own and store it in a stateful directory, like `/var/lib/nncp/config`. If we pair this with [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH) I think we have a reasonable chance at running this service with `DynamicUser = true;`.
