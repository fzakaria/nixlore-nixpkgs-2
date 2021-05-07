From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recompute all cargoSha256/cargoHash
Date: Fri, 07 May 2021 07:06:22 +0000
Message-ID: <121994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121994
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Rust 1.50.0 incorporated a Cargo change (https://github.com/rust-lang/cargo/pull/8937) in which `cargo vendor` erroneously changed permissions of vendored crates. This was fixed in Rust 1.51.0 (https://github.com/rust-lang/cargo/pull/9131). Unfortunately, this means that all `cargoSha256`/`cargoHash`es produced during the Rust 1.50.0 cycle are potentially broken.

The long-term solution for this issue is that we should probably apply our own normalization for permissions (#121259). But first, we should check/update `cargoSha256`/`cargoHash` tree-wide.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121994
