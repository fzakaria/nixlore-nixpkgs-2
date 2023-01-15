From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-rust-crate: dontStrip=!release
Date: Sun, 15 Jan 2023 08:19:59 +0000
Message-ID: <210843.patch.7581ae2d2b6f@nixpkgs.nixlore.dev>
In-Reply-To: <210843@nixpkgs.nixlore.dev>
References: <210843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210843/commits/7581ae2d2b6fe1bd96cea36a748ba1f5152c51ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this PR, unlike `RUST_LIB_BACKTRACE=1 cargo run` you won't
get line numbers in backtraces from binaries built with:

```
nix build -f Cargo.nix --arg release false
```

This PR fixes that.
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 98030225bcbb..c7acbe2dd46a 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -350,6 +350,7 @@ crate_: lib.makeOverridable
           metadata hasCrateBin crateBin verbose colors
           extraRustcOpts buildTests codegenUnits;
       };
+      dontStrip = !release;
       installPhase = installCrate crateName metadata buildTests;
 
       # depending on the test setting we are either producing something with bins
