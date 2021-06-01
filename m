From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 08:18:24 +0000
Message-ID: <125180.rc642884938@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642884938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -312,13 +319,20 @@ in
>          let
>            wmNames = map (wm: wm.wmName) flashbackWms;
>            namesAreUnique = lib.unique wmNames == wmNames;
> +          panelModulesEnv = pkgs.buildEnv {
> +            name = "gnome-panel-modules";
> +            # We always want to include the stock panel applets from the gnome-panel package.
> +            paths = [ pkgs.gnome.gnome-panel ] ++ cfg.flashback.panelPackages;
> +            buildInputs = [ pkgs.gnome.gnome-panel ] ++ cfg.flashback.panelPackages;

Why `buildInputs`? Are not paths enough?
