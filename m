From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop autostart does not work on NixOS
Date: Sat, 04 Dec 2021 04:33:04 +0000
Message-ID: <148551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148551
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

telegram-desktop has a setting for “Launch Telegram when system starts”. Ticking this checkbox causes `~/.config/autostart/telegramdesktop.desktop` to be created and throughout this file the executable is being referred to as `/nix/store/...-telegram-desktop-3.1.11/bin/.telegram-desktop-wrapped`, which is the actual ELF binary. Unsurprisingly, it means that it crashes on NixOS since all the environment setup done in all the wrappers gets skipped.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `tdesktop`.
2. Go to Settings → Advanced, tick “Launch Telegram when system starts”.
3. (I also ticked “Launch minimized”, I am not sure if it is essential for reproduction or not.)
3. Restart the graphical session (or just try to launch the `Exec=` line from the created .desktop file.

### Expected behavior
The app should launch.

### Additional context

I mean, arguably, this is an upstream issue? I don’t know how this kind of autostart entries is supposed to be created, but, I guess, they are doing it fully themselves? Instead of somehow resolving the path to their binary, they should just look at `argv[0]` (which will be `$HOME/.nix-profile/bin/telegram-desktop`) or at what is written in their original .desktop file (which would be slightly trickier, since, um, I don’t know if there is a generic way of finding your own .desktop file, plus they need to edit the executable path to pass an additional argument if “Launch minimized” was ticked).

I report it here for discussion and also because, let’s admit it, this behaviour is likely only ever causes problems on NixOS.

### Notify maintainers
@oxalica @primeos @VergeDX

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ tdesktop ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148551
