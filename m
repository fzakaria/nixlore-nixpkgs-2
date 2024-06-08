From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sat, 08 Jun 2024 19:38:46 +0000
Message-ID: <200654.rc1632097234@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632097234
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,30 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

This is a bad practice, generally you should avoid using `with` outside of package sets. Access the functions directly from lib, eg.: `lib.mkEnableOption`.
