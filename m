From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter/update: use `unionOfDisjoints`
Date: Sat, 17 Dec 2022 12:16:59 +0000
Message-ID: <206527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206527
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2b534fee3d5bbee6944de149b312dbf3b4b71052/lib/attrsets.nix#L919-L931

The semantics are slightly different (`unionOfDisjoint` is lazy: it won't fail until an overlapping attribute is accessed), but this doesn't matter because `allGrammars` is consumed strictly.

This has better complexity than `intersectLists`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206527
base-commit: 2b534fee3d5bbee6944de149b312dbf3b4b71052
