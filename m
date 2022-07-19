From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.xorgserver: 1.20.13 -> 21.1.4
Date: Tue, 19 Jul 2022 15:31:46 +0000
Message-ID: <182103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182103
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses "multiple input validation failures in X server
extensions" as reported in
https://lists.x.org/archives/xorg/2022-July/061035.html

These issues can lead to privilege escalation when the X server is
running as root (as it still often does on NixOS), as well as remote
code execution via SSH X forwarding.

Fixes CVE-2022-2319
Fixes CVE-2022-2320

I will have a look if we can backport just the security patches, or if we'll need the whole (somewhat unusually numbered) version bump. I suspect that if the patches aren't trivial to backport, the X server is a stable enough piece of software that it should be safe to backport the whole version.

###### Things done

- [x] Ran NixOS tests for xfce and sway
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182103
base-commit: d57f20b903c801b9325aea6279a4d61d19368fb0
