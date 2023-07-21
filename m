From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 21 Jul 2023 13:24:27 +0000
Message-ID: <236041.rc1270673383@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1270673383
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
> @@ -0,0 +1,57 @@
> [...]
> +    enable = mkEnableOption (lib.mdDoc "Wayfire, a wayland compositor based on wlroots.");
> +
> +    package = mkPackageOptionMD pkgs "wayfire" { };
> +
> +    plugins = mkOption {
> +      type = types.listOf types.package;
> +      default = with pkgs.wayfirePlugins; [ wf-shell ];
> +      defaultText = literalExpression "with pkgs.wayfirePlugins; [ wcm wf-shell ]";

```suggestion
      defaultText = literalExpression "with pkgs.wayfirePlugins; [ wf-shell ]";
```
