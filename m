From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd initrd doesn't restore backlight levels
Date: Mon, 20 Jun 2022 16:32:15 +0000
Message-ID: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `boot.initrd.systemd.enable = true;`, my screen's brightness is reset to 100% on reboot. `systemd-backlight@leds:tpacpi::kbd_backlight.service` starts up but `systemd-backlight@backlight:amdgpu_bl0.service` doesn't. Not sure how to debug this. I'm on a thinkpad T14s.

**Clarification**: the issue is not that the brightness level is 100% in the initrd, but that it *stays* 100% after booting. In other words `systemd-backlight` *never* starts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178345
