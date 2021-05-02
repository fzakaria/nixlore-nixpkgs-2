From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Sun, 02 May 2021 20:42:44 +0000
Message-ID: <113957.rc624752324@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc624471914@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc624471914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r624752324
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -54,7 +53,11 @@ let
>      "org.gnome.SettingsDaemon.Wacom"
>      "org.gnome.SettingsDaemon.XSettings"
>    ];
> -  requiredComponents = wmName: "RequiredComponents=${lib.concatStringsSep ";" ([ wmName ] ++ requiredComponentsCommon ++ requiredComponentsGsd)};";
> +  requiredComponents = wmName: enableGnomePanel: "RequiredComponents=${lib.concatStringsSep ";" ([ wmName ] ++ requiredComponentsCommon enableGnomePanel ++ requiredComponentsGsd)};";
> +
> +  # Make an ASCII filename-friendly name for a wm configuration, similar to Nix.
> +  mkWmName = args@{ wmLabel, wmCommand, enableGnomePanel }: builtins.substring 0 32 (builtins.hashString "sha256" (builtins.toJSON args));

I think this is better for the user, since this name is only needed internally and this way it can't be named in a way that breaks things.
