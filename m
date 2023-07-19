From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Wed, 19 Jul 2023 13:22:20 +0000
Message-ID: <243995.rc1268068254@nixpkgs.nixlore.dev>
In-Reply-To: <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1268068254
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,142 @@
> +{ config, lib, pkgs, utils, ... }:
> +
> +let
> +  cfg = config.systemd.sysupdate;
> +
> +  writeDefinition = name: transferDefinition: pkgs.writeText
> +    "${name}.conf"
> +    (lib.generators.toINI { } transferDefinition);

Can we not replace all of this with a simple `pkgs.formats.ini`?
