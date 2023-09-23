From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When updating `nixpkgs-check-by-name`, it should be run on Nixpkgs
Date: Sat, 23 Sep 2023 00:21:26 +0000
Message-ID: <256789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256789
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the `nixpkgs-check-by-name` tooling is updated, it should be run on Nixpkgs in the same PR. This also relates to https://github.com/NixOS/nixpkgs/issues/256788.

This could be achieved using `passthru.tests` on the `tests.nixpkgs-check-by-name` derivation which copies Nixpkgs to the store and then runs the tooling on it in a derivation. This would then automatically be run when a commit with the `tests.nixpkgs-check-by-name: ` prefix is in the PR. This is however fairly slow and expensive due to the Nixpkgs copy.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256789
