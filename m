From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 06 Oct 2021 02:57:42 +0000
Message-ID: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Each time we want to add a big application with lots of JS dependencies, someone says it will slow down eval.

Running yarn itself in a fixed-output derivation is a relatively high risk (depending on who you ask a misuse of FOD), as changes in yarn might lead to invisible breakage of the FODs

=> Let's instead only do the downloads of tars and git repos with a small (~100 line) program
Afterwards we can run yarn in a proper derivation, just as if we had imported the `offline_cache` of a yarn2nix `yarn.nix` (see gitlab, element).

Inspired by:

- A discussion with @luxferresum yesterday
- fetchCargoTarball
- https://github.com/NixOS/nixpkgs/pull/138233
- https://github.com/NixOS/nixpkgs/pull/128749

Implementation details that need to be worked out:

- [x] If a download or nix-prefetch-git fails, it should exit imediately
- [x] We might want to check the hash of tarballs we downloaded. Yarn will do it afterwards anyways, but better catch it earlier.
- [x] Maybe add the yarn.lock file to the output, so that it can be compared in the proper derivation (like buildRustPackage will tell you that Cargo.lock changed when you forget to update the hash)
  - this is partially redundant since yarn would most likely fail
- [ ] We need to do more checks on the reproducability of git tarballs on different systems, like the differences in symlink permissions we had in #128749
- [x] Write tests

###### Things done
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140701
base-commit: 0645328c22635a9fdd18a79ffb96f9f6a10ee47a
