From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] audit: pull upstream fix for linux-headers-5.15
Date: Mon, 01 Nov 2021 07:14:07 +0000
Message-ID: <144077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144077
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it apply rawmemchr patch unconditionally.

Without the change `audit` fails to build against `linux-headers-5.15` as:

    audit> interpret.c:48:10: fatal error: linux/ipx.h: No such file or directory
    audit>    48 | #include <linux/ipx.h>
    audit>       |          ^~~~~~~~~~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144077
base-commit: f4b6e97c0d58feeba0d82c76f52cf9cb4db51a22
