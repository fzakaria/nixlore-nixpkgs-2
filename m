From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agda: fix passthru
Date: Sun, 12 Feb 2023 13:48:32 +0000
Message-ID: <215990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215990
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `//` override to `agda.passthru.tests` is non-recursive so it destroys everything else under `passthru`, and furthermore does not go through `mkDerivation` so that we end up with different values for `agda.tests` and `agda.passthru.tests`.

Fix it by moving the `allPackages` test to the definition of `withPackages`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215990
base-commit: 8c619a1f3cedd16ea172146e30645e703d21bfc1
