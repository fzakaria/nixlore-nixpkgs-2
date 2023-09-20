From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 12:15:35 +0000
Message-ID: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to generate SBOMs and filter derivations based on license without relying on evaluation time information.

The downside is that changing meta attributes triggers a rebuild (which shouldn't have much impact with CA derivations).

Another downside is disk space usage, for example pkgs.git closure of .drv files goes from 3.8MB to 4.4MB.

This is part of a larger effort to bring security vulnerability notifications to https://cachix.org and anyone else that wants to have the automation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256296
base-commit: e99603603deb36e7f5fe033c5f2085c55ffdaa8e
