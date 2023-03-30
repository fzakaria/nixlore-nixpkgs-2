From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-panel: Allow embedding plugins in derivation.
Date: Thu, 30 Mar 2023 03:09:22 +0000
Message-ID: <223611.c1489621181@nixpkgs.nixlore.dev>
In-Reply-To: <223611@nixpkgs.nixlore.dev>
References: <223611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223611#issuecomment-1489621181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes thats effectively the usage model (pedantically its the plugins attribute/package, which after realization boils down to a path). The implementation is basically the equivalent of a regular nixpkgs `lib.symlinkJoin` but done at the derivation realization. It's done this way as by default (with Nix build mangling) xfce4-panel will look for its plugins only in its realized path (in the NixOS case a patch file is executed to change this to the global-assumed-to-exist path `/run/current-system/sw/`). So to get the plugins found (when you aren't on NixOS or you don't want to install this package in your system configuration) I symlink them explicitly into the xfce4-panel's realized path. This is a safe symlink as the plugins attributes/packages are specified and pulled in with Nix string interpolation (and thus will have to exist/be realized first).


e.g.
With nixpkgs checked out to `/nixpkgs` (and on this changes branch)
If I want xfce4-panel to be built with three external plugins 'genmon, pulsaudio and notes'
```
$ nix-shell -p 'let pkgs=import /nixpkgs { }; in pkgs.xfce.xfce4-panel.override { isNixOS = false; embedPlugins = [ pkgs.xfce.xfce4-genmon-plugin pkgs.xfce.xfce4-pulseaudio-plugin pkgs.xfce.xfce4-notes-plugin ]; }'
```

Which will realize the xfce4-panel derivation, creating this path:
```
/nix/store/7h30c18kfm66hkqijhy3016km0lh83kc-xfce4-panel-4.18.2
```

Which contains the regular builtin plugins and 3 symlinks to the 3 external plugin packages paths
```
$ ls /nix/store/7h30c18kfm66hkqijhy3016km0lh83kc-xfce4-panel-4.18.2/share/xfce4/panel/plugins/
actions.desktop
applicationsmenu.desktop
clock.desktop
directorymenu.desktop
genmon.desktop -> /nix/store/rhkj6248h6wzx7qdsykxc0ycpy7142ip-xfce4-genmon-plugin-4.1.1/share/xfce4/panel/plugins/genmon.desktop
launcher.desktop
pager.desktop
pulseaudio.desktop -> /nix/store/js65kiwdm4j8m32y1m5akcg80qclsaac-xfce4-pulseaudio-plugin-0.4.5/share/xfce4/panel/plugins/pulseaudio.desktop
separator.desktop
showdesktop.desktop
systray.desktop
tasklist.desktop
windowmenu.desktop
xfce4-notes-plugin.desktop -> /nix/store/11xbhwas7mz7gbazagrlj6qldxibyc68-xfce4-notes-plugin-1.10.0/share/xfce4/panel/plugins/xfce4-notes-plugin.desktop
```
