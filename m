From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Fri, 13 May 2022 10:44:11 +0000
Message-ID: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since, 4ddc78818e4d69605f49f5f8faa22fb4601b0a0c systemd-boot-builder
is broken in two ways:

  * if no systemd-boot is currently installed *and* the NIXOS_INSTALL_BOOTLOADER
    env variable is not set, it will try to run "bootctl update", which will fail
  * if the currently installed systemd-boot version is newer than the version
    we're about to install, it will also try to run "bootctl update", which will fail

This patch changes the behaviour,

  * for the first case to still fail, but not even bother to try running
    "bootctl update" and instead throwing erroring out with an exception
  * for the second case to leave the newer version in place, restoring
    the pre - 4ddc78818e4d69605f49f5f8faa22fb4601b0a0c behaviour

To do the proper version check a new "should_update" helper function was introduced,
mimicing the compare_product C function from bootctl.

This change allows to again switch to a different NixOS configuration which contains
an older systemd-boot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172849
base-commit: a8ac96cd39fa6d7e6e868de4f82b25ee2fc99d0b
