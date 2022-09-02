From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krusader does not run, and does not run well...
Date: Fri, 02 Sep 2022 18:11:39 +0000
Message-ID: <178445.c1235780959@nixpkgs.nixlore.dev>
In-Reply-To: <178445@nixpkgs.nixlore.dev>
References: <178445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178445#issuecomment-1235780959
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace shows access to

```
/run/current-system/sw/share/kservices5/
/run/current-system/sw/share/kservices5/emoticonstheme_kde.desktop
/run/current-system/sw/share/icons/
/run/current-system/sw/share/icons/breeze-dark/index.theme
/run/current-system/sw/lib/qt-5.15.5/plugins/iconengines/
/run/current-system/sw/share/mime/generic-icons
```

`/run/current-system/sw/share/icons/` is probably found via `XCURSOR_PATH`

```
echo $XCURSOR_PATH | tr : $'\n' 
/nix/store/3n7kzs4b6kd3qxishy646igkw21y4csm-plasma-workspace-5.25.4/share/icons
/home/user/.icons
/home/user/.local/share/icons
/home/user/.nix-profile/share/icons
/home/user/.nix-profile/share/pixmaps
/etc/profiles/per-user/user/share/icons
/etc/profiles/per-user/user/share/pixmaps
/nix/var/nix/profiles/default/share/icons
/nix/var/nix/profiles/default/share/pixmaps
/run/current-system/sw/share/icons
/run/current-system/sw/share/pixmaps
~/.icons
/var/empty/share/icons
/var/empty/share/pixmaps
/var/empty/X11R6/lib/X11/icons
```

the `breeze-dark` theme is probably chosen from `~/.config/kdedefaults/kdeglobals`

```
grep -r breeze-dark ~/.config/kde*
/home/user/.config/kdedefaults/kdeglobals:Theme=breeze-dark
```
