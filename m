From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK_THEME is not set by plasma wayland
Date: Fri, 26 Aug 2022 14:19:32 +0000
Message-ID: <155292.c1228549994@nixpkgs.nixlore.dev>
In-Reply-To: <155292@nixpkgs.nixlore.dev>
References: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292#issuecomment-1228549994
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing most GTK apps as described in https://github.com/NixOS/nixpkgs/issues/180720#issuecomment-1228334905 (on @SuperSamus' issue), I still seem to need `GTK_THEME` for anything *presumably* using `libadwaita` (based on https://wiki.archlinux.org/title/GTK#Themes):
```console
$ dconf read /org/gnome/desktop/interface/gtk-theme
'Breeze'
$ easyeffects # Still looks like Adwaita...
$ GTK_THEME=Breeze-Dark easyeffects # Absolutely Breeze-y!
```

So I'm worried I'll have to stick `GTK_THEME=Breeze-Dark` in my NixOS configuration.
