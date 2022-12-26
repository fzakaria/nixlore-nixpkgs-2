From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nim program closures bloated by reference to Nim compiler
Date: Mon, 26 Dec 2022 04:47:28 +0000
Message-ID: <207795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nim programs contain a full-path reference to the Nim standard library, which pulls the Nim compiler into the programs' store closure.

### Steps To Reproduce
Steps to reproduce the behavior:
- nix path-info -rsSh nixpkgs#nimPackages.c2nim | sort -nk3 | less
- nix path-info -rsSh nixpkgs#nimmm | sort -nk3

### Additional context
https://discourse.nixos.org/t/closure-size-of-binaries-produced-by-nim/23963

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207795
