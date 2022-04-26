From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: always call sudo when not root
Date: Tue, 26 Apr 2022 21:04:29 +0000
Message-ID: <170501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170501
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Perhaps there is some circumstance I am overlooking, but root access is necessary to rebuild the system, so the only scenario where we don't need `sudo` is when calling `nixos-rebuild` as root.

Perhaps as a failsafe for those who use `sudo` alternatives, we should check if sudo exists in PATH first? Open to suggestions on that.

Fixes #169193

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170501
base-commit: 1651000b711dc154316cbe94f613b8f79738a4bb
