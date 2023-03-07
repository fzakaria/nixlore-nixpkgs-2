From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Tue, 07 Mar 2023 11:00:07 +0000
Message-ID: <218545.rc1127691478@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1127691478
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,369 @@
> +{ config, lib, options, pkgs, utils, ... }:
> +with lib;
> +let
> +  cfg = config.services.wstunnel;
> +  attrsToArgs = attrs: utils.escapeSystemdExecArgs (
> +    mapAttrsToList
> +    (name: value: if value == true then "--${name}" else "--${name}=\"${value}\"")

escaping here will also escape the `"` you've inserted around the value, that's probably not what's wanted here. removing them will be safe since escaping already packs the entire argument into a double-quoted string
