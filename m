From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] vim wrapper improvements
Date: Sun, 20 Mar 2022 17:02:24 +0000
Message-ID: <164994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/126386.

The current wrapper only includes vim, gvim and the man pages (optionally). This rewrite distinguishes two scenarios, which I expect cover the majority of use cases:

- standalone mode, when `name != "vim"`, means the user already has a vim in scope and only wants to add a customized version with a different name. In this case we only include wrappers for `/bin/*vim`.
- non-standalone mode, when `name == "vim"`, means the user expects a normal vim package that uses the specified configuration. In this case we include everything in the original derivation, with wrappers for all the executables that accept a vimrc.

Other cases are possible using the arguments. I've added warnings when the old arguments are used to hopefully make the transition easy.

I also simplified the `vim_configurable` derivation a bit. In the future I'd also like to unify the two derivations (`default.nix` and `configurable.nix`). It seems like `vim` could be an instance of `vim_configurable` with some things disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164994
base-commit: 6a74aa0a1372c93571ce3c0ce4e23daf05df019e
