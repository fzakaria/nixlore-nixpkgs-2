From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "babashka: 0.7.0 -> 0.7.2"
Date: Thu, 30 Dec 2021 01:58:43 +0000
Message-ID: <152637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152637
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#152621

The recent `babashka` 0.7.2 is trying to download `deps.clj` even in cases where it wouldn't before. This is causing issues to use babashka to build other packages (like `clojure-lsp`), since inside the Nix build environment there is no access to the internet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152637
base-commit: 91018bacf96119fed15796f73f9fa652357bf498
