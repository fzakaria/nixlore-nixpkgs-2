From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-stage-1: Revert assertions about initrd commands
Date: Sat, 22 Apr 2023 14:29:50 +0000
Message-ID: <227623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227623
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This assertion was not as well tested as I thought. There are a variety of modules (including ZFS) that break it. We don't need to *implement* all those modules in systemd initrd before adding these assertions back in, but we do at least need to correct them all to avoid triggering these assertions and provide warnings or errors when in use with systemd initrd.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227623
base-commit: f9391cf53863fe026c0461ed13cee3df52a7a93d
