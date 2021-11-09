From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolphinEmuMaster: creates two .desktop files
Date: Tue, 09 Nov 2021 11:24:43 +0000
Message-ID: <145185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145185
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The derivation of `dolphinEmuMaster` creates a different .desktop file from the "official" one that has a different name. This is probably done in order to differentiate the two versions of `dolphinEmu` in case someone installs both of them, but the problem is that while it creates a new one, it doesn't delete the "official" one.
Also, the new .desktop file should also set `QT_QPA_PLATFORM=xcb`, otherwise games don't launch in Wayland. (Though maybe it should be a wrapper instead)
(And, unrelated, but why `dolphinEmu` and not `dolphin-emu`?)

The same also applies to PATH: there are both `dolphin-emu` and `dolphin-emu-master` (which is a link made by the derivation to `dolphin-emu` in the folder).

For consistency, there should be made a `dolphin-emu-nogui-master`, otherwise if both dolphins are installed, one overwrites the other in PATH.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install dolphinEmuMaster;
2. Open an app launcher;
3. There are both the original "Dolphin Emulator" and the new "Dolphin Emulator (master)" that open the same app (the master one doesn't set `QT_QPA_PLATFORM=xcb).
4. In PATH there are both `dolphin-emu` and `dolphin-emu-master` (which is a link).

### Expected behavior
There should only be the "Dolphin Emulator (master)" desktop file, and in PATH there should be only `dolphin-emulator-master` (and `dolphin-emu-nogui-master` instead of `dolphin-emu-nogui`).

### Notify maintainers

@MP2E @ashkitten

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145185
