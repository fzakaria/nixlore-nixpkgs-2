From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 05 Sep 2020 21:07:34 +0000
Message-ID: <95412.c687663339@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-687663339
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

I've tried this command:
> grep -R 'GTK_MODULES' ~/nixpkgs
- but it does not seem like any packages has 'GTK_MODULES' manually configured.

I've also looked in /nix/store but have yet to find if 'GTK_MODULES' is loaded in the source code for eg. mate-terminal.

In Arch Linux appmenu is also present in both a gtk 2 and 3 version but only the gtk 3 version gets loaded with gtk 3 apps.

When looking at this:
> ~/nixpkgs/nixos/modules/programs/environment.nix: GTK_PATH = [ "/lib/gtk-2.0" "/lib/gtk-3.0" ];
- and the the error output while starting mate-terminal: 
> (mate-terminal:4179): Gtk-WARNING **: 20:34:49.300: GTK+ module /run/current-system/sw/lib/gtk-2.0/modules/libappmenu-gtk-module.so cannot be loaded.
- it seems to me that there's a bug in nix where it first tries to load gtk-2.0 with gtk 3 apps.

Could this be because GTK_PATH is exported system wide in NixOS whereas in Arch is just set automatically at run time?
