From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder refusing to update
Date: Tue, 31 May 2022 14:50:25 +0000
Message-ID: <175611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175611
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handling of the string length condition in should_update
was broken, as evident with the log message

> leaving systemd-boot 246 in place (250.4 is not newer)

when updating an old NixOS system.

Fixes a30de3b849bb29b4d2206e1a652707fba8ea18a4

Sorry, I goofed up following the code in `bootctl.c`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175611
base-commit: 0fce602773c28f5e9532c1dde588304fc630c0a9
