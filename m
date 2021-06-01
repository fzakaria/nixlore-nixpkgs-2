From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 08:59:13 +0000
Message-ID: <125180.rc642916329@nixpkgs.nixlore.dev>
In-Reply-To: <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.patch.6bcd4fe4effb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642916329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -161,6 +161,11 @@ let
>              fi
>  
>              export XDG_DATA_DIRS=${wmApplication}/share:${gnomeSession}/share:${gnome-flashback}/share:${gnome-panel}/share:$XDG_DATA_DIRS
> +            ${lib.optionalString enableGnomePanel ''
> +              export NIX_GNOME_PANEL_MODULESDIR=${panelModulesPath}/lib/gnome-panel/modules
> +              export XDG_DATA_DIRS=${panelModulesPath}/share:$XDG_DATA_DIRS 
> +              export GSETTINGS_SCHEMAS_PATH=${panelModulesPath} $GSETTINGS_SCHEMAS_PATH

This is only an auxiliary variable used by the `wrapGAppsHook`, it has no effect at runtime. You will need to add the schema directories to `XDG_DATA_DIRS`. I guess you could add something like

```nix
export XDG_DATA_DIRS=${lib.concatMapStringsSep ":" (pkg: builtins.dirOf (builtins.dirOf (glib.getSchemaPath pkg))) panelModulesPath}:$XDG_DATA_DIRS
```

But that would still only help with schemas originating from the packages. For schema dependencies from other packages, you would also need to list them here or patch the [source code](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c).

Also, rather than wrapping gnome-session, you could create `gnome-panel-with-applets` package like Pantheon does (they also use a different way of adding schemas to the wrapper: https://github.com/NixOS/nixpkgs/commit/1575b3971cc0fb5cb4d088f67548b719b417e3f6). But it would be much easier if we could split libgnome-panel and gnome-panel into two different derivations.
