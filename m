From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "linux-kernel: disable BTF on 32-bit platforms on kernels 5.15+"
Date: Mon, 11 Jul 2022 01:35:28 +0000
Message-ID: <181031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181031
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 79e05fb16b1af292e50cc0c479809cc66b47b087.

broken 32bit BTF builds got fixed in #175467 by switching libbpf from libelf to elfutils, as a side-product of the upgrade, so we don't need this anymore.

This slows down kernel builds a tiny bit so if the status quo is that nobody cares we might be just as well with it off though, I just mostly want to get ofborg to test a kernel build to confirm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181031
base-commit: f904e3562aabca382d12f8471ca2330b3f82899a
