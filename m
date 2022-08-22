From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/../rust.section.md: prominently mention `buildRustXX` names
Date: Mon, 22 Aug 2022 21:34:34 +0000
Message-ID: <187921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This was a source of massive confusion for me when I first learned my way around nixpkgs' rust machinery:

* `buildRustPackage` should have been named `buildRustCrateUsingCargo`

* `buildRustCrate` should have been named `buildRustCrateUsingNix` (or maybe `buildRustCrateUsingRustC`)

I seek to save others from the confusion I experienced.  It is, unfortunately, too late to change these names.  Let's do the next best thing and make the names `buildRustPackage` and `buildRustCrate` very prominent in the documentation, so readers see immediately that they need to memorize the following jargon:

* `buildRustPackage` means "build this Rust crate by calling `cargo` in one (or two) monolithic derivations"

* `buildRustCrate` means "build this Rust crate by calling `rustc` in one derivation for each crate"

See also: #187919, #187922

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187921
base-commit: 3297274b6d6fd40df8b551a6c9f965b44560712b
