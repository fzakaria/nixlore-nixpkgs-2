From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Sun, 23 Jul 2023 14:43:48 +0000
Message-ID: <236041.rc1271462774@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.af0482207b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1271462774
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
> @@ -0,0 +1,55 @@
> [...]
> +    enable = lib.mkEnableOption (lib.mdDoc "Wayfire, a wayland compositor based on wlroots.");
> +
> +    package = lib.mkPackageOptionMD pkgs "wayfire" { };
> +
> +    plugins = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = with pkgs.wayfirePlugins; [ wf-shell ];
> +      defaultText = lib.literalExpression "with pkgs.wayfirePlugins; [ wcm wf-shell ]";

Given what you said before,

```suggestion
      default = with pkgs.wayfirePlugins; [ wcm wf-shell ];
      defaultText = lib.literalExpression "with pkgs.wayfirePlugins; [ wcm wf-shell ]";
```
