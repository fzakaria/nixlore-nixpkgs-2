From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] removeReferencesTo: kill lone hashes
Date: Thu, 25 Aug 2022 15:33:33 +0000
Message-ID: <188299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188299
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix counts any occurrence of a store path's *hash* as a reference, even without a store directory prefix. The current version only kills references of the form `/nix/store/<hash>-`, which can fail e.g. for compressed files.

This change might break things, but only in a good way: it will reveal references that weren't supposed to be there (though I doubt we have any instances of this in nixpkgs).

cc @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188299
base-commit: 187be07f46ed2c129f074631971d1586d4acb371
