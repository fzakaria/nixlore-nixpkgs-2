From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "treewide: replace base64 encoded hashes"
Date: Fri, 05 Jun 2020 03:00:42 +0000
Message-ID: <89520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89520
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7b3a2963d1e8901df0d2b872485e14df4889c99a.

###### Motivation for this change

The original change breaks node2nix updates https://github.com/NixOS/nixpkgs/pull/89423#issuecomment-639159796
To properly get rid of base64 would require additional work to be done on node2nix side.

###### Things done

- Tested to eval with Nix 2.0:
```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/48d9754d2b110ea4b5e7248b74eec52befcd136c.tar.gz -p nix --pure --run "nix-build --version && nix-build . -A lingot.src"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89520
base-commit: 810f240c2a2bc9962764b507d8c1bb67a183fbb8
