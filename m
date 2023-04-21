From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lhs2tex: distribute again
Date: Fri, 21 Apr 2023 07:41:13 +0000
Message-ID: <227406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227406
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/ad6a0e8a63e1 I added `lhs2tex` (a useful tool of its own) to the toplevel  and the `release-haskell.nix` file, so that users will find it on the cache.

Turns out that this didn’t quite work, because it was removed from things to be distributed in `pkgs/development/haskell-modules/configuration-common.nix`, since https://github.com/NixOS/nixpkgs/commit/b6b13e45f8a9 7 years ago. (HT to @vcunat for helping me figure that out.)

I assume (but couldn’t quite reproduce) that at some point in the past, the `lhs2tex` package built the users guide during the build, which pulled in TeXLive during the build, which was not welcome on hydra. But at least today, it seems that this is no longer the case (the build script says “Documentation cannot be rebuilt without pdflatex” and the final package does not contain the users guide).

So I guess we can easily build lhs2tex again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227406
base-commit: faaa461aa8313a529aeb90adec384c80305c6704
