From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Fri, 17 Dec 2021 14:55:53 +0000
Message-ID: <146011.rc771456608@nixpkgs.nixlore.dev>
In-Reply-To: <146011.rc759255363@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.rc759255363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r771456608
X-GitHub-Login: ghost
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

This is complicated because `/etc/nncp.hjson` must contain private keys and configuration, but nodes can only connnect to each other when the public key is known. It may be better to use a [configuration directory](http://www.nncpgo.org/Configuration-directory.html).
