From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 20:05:23 +0000
Message-ID: <225292.rc1161152456@nixpkgs.nixlore.dev>
In-Reply-To: <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.patch.dd33a7a9b9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161152456
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -0,0 +1,197 @@
> +{ config, lib, pkgs, utils, ... }:
> +with lib;
> +with utils;

Global `with` statements are discouraged, since you are importing lots of things into the global context.

Instead you could `inherit (utils) escapeSystemdPath` to just take what you need. Same for `lib`.
