From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: 18.9 -> 19.0
Date: Sun, 17 Jan 2021 13:17:36 +0000
Message-ID: <105417.c761811390@nixpkgs.nixlore.dev>
In-Reply-To: <105417@nixpkgs.nixlore.dev>
References: <105417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105417#issuecomment-761811390
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for this!

I can confirm that kodi-wayland works quite well. As for tested plugins, I have tested these:

- vfs.sftp: works perfectly as before
- OSMC skin: automatically disabled because detected as not compatible
- Steam Controller: in the logs it says that it was also automatically disabled, but it is still marked as enabled. The Steam Controller I have with me can control Kodi without any issue with the desktop configuration, but not in the "gamepad" configuration.
- Steam Launcher: needs xdotool and wmcontrol installed, but even then it fails to start Steam (might be because I am on a wayland wm)

---

Result of `nix-review pr 105417` [1](https://github.com/Mic92/nix-review)

  1 package are marked as broken and were skipped:
- kodiPlugins.yatp (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)

  17 package were built:
- kodi (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodi-gbm (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodi-gbm-unwrapped (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodi-unwrapped (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodi-wayland (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodi-wayland-unwrapped (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.inputstream-adaptive (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.joystick (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.kodi-platform (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.pvr-hdhomerun (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.pvr-hts (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.pvr-iptvsimple (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.steam-controller (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.steam-launcher (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.svtplay (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.vfs-libarchive (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
  - kodiPlugins.vfs-sftp (kodi-x11 ,kodi-x11-unwrapped ,kodiPlugins.kodi)
