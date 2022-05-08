From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/boot: fix intermittent biosUsb failure
Date: Sun, 08 May 2022 13:33:55 +0000
Message-ID: <172059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/15690, fixes https://github.com/NixOS/nixpkgs/issues/104642, fixes https://github.com/NixOS/nixpkgs/issues/170803 🤞

Based on our observations in https://github.com/NixOS/nixpkgs/issues/170803, the issue doesn't seem to occur when using the ACPI PM timer instead of the TSC timer, so we use a patched seabios for the biosUsb test with `CONFIG_TSC_TIMER` disabled.

Note that the bug is reported upstream https://mail.coreboot.org/hyperkitty/list/seabios@seabios.org/thread/OUTHT5ISSQJGXPNTUPY3O5E5EPZJCHM3/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172059
base-commit: ce34f1220343ca3dc55891f4c20928bab86fa572
