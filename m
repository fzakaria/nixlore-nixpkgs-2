From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 05 Apr 2023 08:19:43 +0000
Message-ID: <221229.c1497103406@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1497103406
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank I tried rebuilding this after cherry-picking on master and I can no longer build

```
cargo-deps-vendor.tar.gz> source root is source
cargo-deps-vendor.tar.gz> patching sources
cargo-deps-vendor.tar.gz> configuring
cargo-deps-vendor.tar.gz> no configure script, doing nothing
cargo-deps-vendor.tar.gz> building
cargo-deps-vendor.tar.gz> source = "git+https://github.com/ankitects/rust-csv.git?rev=1c9d3aab6f79a7d815c69f925a46a4590c115f90#1c9d3aab6f79a7d815c69f925a46a4590c115f90"
cargo-deps-vendor.tar.gz> source = "git+https://github.com/ankitects/rust-csv.git?rev=1c9d3aab6f79a7d815c69f925a46a4590c115f90#1c9d3aab6f79a7d815c69f925a46a4590c115f90"
cargo-deps-vendor.tar.gz> source = "git+https://github.com/ankitects/linkcheck.git?rev=2f20798ce521cc594d510d4e417e76d5eac04d4b#2f20798ce521cc594d510d4e417e76d5eac04d4b"
cargo-deps-vendor.tar.gz> ERROR: The Cargo.lock contains git dependencies
cargo-deps-vendor.tar.gz> This is currently not supported in the fixed-output derivation fetcher.
cargo-deps-vendor.tar.gz> Use cargoLock.lockFile / importCargoLock instead.
```

It looks like you'll need to switch to lockFile with a Cargo.lock in nixpkgs like I did for anki-sync-server-rs in the other PR (I assume they turned on fixed-output derivation style building recently? I'm pretty sure I was able to build on this system on your branch before rebasing... will recheck and update if not.
