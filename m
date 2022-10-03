From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Mon, 03 Oct 2022 12:47:17 +0000
Message-ID: <187960.c1265389464@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#issuecomment-1265389464
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems dependencies `curl` `hostname` and `gawk` are missing from the FHS?

Log output
```log
(14:41:09) INFO:    [Legendary]:       Running command: /nix/store/1dczd5hlvaz9vra4cw2150v2v3qnzsm4-heroic-2.4.3/libexec/heroic/deps/heroic/public/bin/linux/legendary --version
/bin/sh: line 1: hostname: command not found
(14:41:09) INFO:    [Legendary]:       Legendary location: /nix/store/1dczd5hlvaz9vra4cw2150v2v3qnzsm4-heroic-2.4.3/libexec/heroic/deps/heroic/public/bin/linux/legendary
(14:41:09) INFO:    [Gog]:             GOGDL location: /nix/store/1dczd5hlvaz9vra4cw2150v2v3qnzsm4-heroic-2.4.3/libexec/heroic/deps/heroic/public/bin/linux/gogdl
(14:41:09) INFO:    [Backend]:         

Heroic Version: 2.4.3 Chopper
Legendary Version:  0.20.27 Dark Energy (hotfix)
OS: Fedora Linux KERNEL: 5.19.12-200.fc36.x86_64 ARCH: x64
CPU: Intel Core™ i3-6100U @2.3 GOVERNOR: powersave
RAM: Total: 15.5 GiB Available: 8.45 GiB
GRAPHICS: 
PROTOCOL: wayland

(14:41:09) INFO:    [Backend]:         User Not Found, removing it from Store
APPIMAGE env is not defined, current application is not an AppImage
LaunchProcess: failed to execvp:
xdg-settings
(14:41:09) WARNING: [Backend]:         Failed to register protocol with OS.
[2:1003/144109.830159:ERROR:browser_main_loop.cc(270)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[2:1003/144109.830376:ERROR:browser_main_loop.cc(270)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
[2:1003/144109.830599:ERROR:browser_main_loop.cc(270)] Gtk: gtk_widget_add_accelerator: assertion 'GTK_IS_ACCEL_GROUP (accel_group)' failed
(14:41:09) INFO:    [Backend]:         AreWeAntiCheatYet data downloaded
(14:41:10) INFO:    [Backend]:         Checking for new Heroic Updates
(14:41:12) WARNING: [Backend]:         Error Downloading Winetricks
(14:41:12) INFO:    [DXVKInstaller]:   Updating vkd3d to: vkd3d-proton-2.6
(14:41:12) WARNING: [DXVKInstaller]:   Error when downloading vkd3d Error: Command failed: curl -L https://github.com/bottlesdevs/vkd3d-proton/releases/download/vkd3d-proton-2.6/vkd3d-proton-2.6.tar.gz -o /home/sofi/.config/heroic/tools/vkd3d/vkd3d-proton-2.6.tar.gz --create-dirs
/bin/sh: line 1: curl: command not found

(14:41:12) INFO:    [DXVKInstaller]:   Updating dxvk to: dxvk-1.10.3
(14:41:12) WARNING: [DXVKInstaller]:   Error when downloading dxvk Error: Command failed: curl -L https://github.com/doitsujin/dxvk/releases/download/v1.10.3/dxvk-1.10.3.tar.gz -o /home/sofi/.config/heroic/tools/dxvk/dxvk-1.10.3.tar.gz --create-dirs
/bin/sh: line 1: curl: command not found
```
