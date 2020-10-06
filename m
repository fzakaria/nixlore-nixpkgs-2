From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] nixos/security/acme: order after nss-lookup.target
Date: Tue, 06 Oct 2020 22:08:46 +0000
Message-ID: <99905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99905
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backport of #99901 cc @NixOS/acme @NixOS/nixos-release-managers.

This should hopefully solve races with DNS servers (such as unbound)
during the activation of a new generation. Previously unbound could
still be unavailable and thus the acme script would fail.

(cherry picked from commit 2c0ee52d91598cc32eb75d1263d00f065c502847)

###### Things done

- [x] ran the NixOS acme test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99905
base-commit: e350a3327e5604a81752581fb81c91475bf4c29a
