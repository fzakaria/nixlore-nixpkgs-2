From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 10:38:07 +0000
Message-ID: <113957.rc641450376@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc624471914@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc624471914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641450376
X-GitHub-Login: jtojnar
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

Yeah, this is not particularly nice:

```
trace: Default graphical session, 'gnome-flashback-xmonad', not found.
Valid names for 'services.xserver.displayManager.defaultSession' are:
  gnome
  gnome-xorg
  gnome-flashback-Metacity-4175ca004519ae58f559894fbcaadd3f
  gnome-flashback-XMonad-8382231e25a9fde7159467bbc610bdbf
  sm.puri.Phosh
```
