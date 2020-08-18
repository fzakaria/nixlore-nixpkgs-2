From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Tue, 18 Aug 2020 18:59:10 +0000
Message-ID: <95412.c675656233@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-675656233
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
I got my last commit to build successfully but starting an GTK3 application supporting appmenu like Mate terminal gave this error:

> (mate-terminal:4179): Gtk-WARNING **: 20:34:49.300: GTK+ module /run/current-system/sw/lib/gtk-2.0/modules/libappmenu-gtk-module.so cannot be loaded.
> GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported.
> Gtk-Message: 20:34:49.300: Failed to load module "appmenu-gtk-module"

Somehow the right appmenu module has to get loaded (either gtk2 or gtk3 depending on the application).
Under Arch Linux this works so I suspect that this issue might be related to the way NixOS is linking libraries and which one are loaded by the application in question but I'm no expert on this.
