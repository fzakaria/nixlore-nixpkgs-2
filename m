From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 06 Mar 2022 22:54:12 +0000
Message-ID: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without that, gnome enables both pipewire and pulseaudio by default;
which leads to issues with eg. bluetooth headsets as the gnome settings
command go to pulseaudio but the headset is connected to pipewire (and
correctly has sound but thus can't be reconfigured)

Fixes https://github.com/NixOS/nixpkgs/issues/163399

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.11, sandbox = "true"
**packages declared changed:** {"nixosTests.gnome", "nixosTests.gnome-xorg"}
**manual tests declared performed:**
 * 😢 not built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * manually overridden these configuration parameters in my config, rebooted and checked the bluetooth headset now works properly

**complies with contributing.md:** ✔ yes
**package nixosTests.gnome:** ✔ continued building
**package nixosTests.gnome-xorg:** ✔ continued building
**closure size for nixosTests.gnome:** ✔ increased by 112 B, from 34.6 KB to 34.7 KB
**tests of nixosTests.gnome:** 😢 there are no tests

**closure size for nixosTests.gnome-xorg:** ✔ increased by 608 B, from 28.4 KB to 29.0 KB
**tests of nixosTests.gnome-xorg:** 😢 there are no tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163075
base-commit: 2fd074051c210519612ad5cf13c4a7278ad7d8aa
