From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 08:25:51 +0000
Message-ID: <113957.rc641366309@nixpkgs.nixlore.dev>
In-Reply-To: <113957.rc624471914@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.rc624471914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641366309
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

And `types.strMatching "[a-zA-Z0-9_-]+"` for the option would work.
