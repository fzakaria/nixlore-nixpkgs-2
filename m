From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkd: reload instead of restarting
Date: Thu, 06 Oct 2022 21:44:56 +0000
Message-ID: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When its configuration files change, reload systemd-networkd (`networkctl reload`) instead of restarting it.

This fixes the following race condition during activation:
- systemd-networkd.service is stopped
- ⚠ someone calls `networkctl`, which immediately restarts networkd, which reconfigures itself using the *old* /etc
- the new /etc is set up
- systemd-networkd.service is started (doing nothing)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194811
base-commit: da6eaf2dbbecc92fb76f93e8197a0ff4c560fc04
