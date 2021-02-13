From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildRustPackage: add assert for verifyCargoDeps
Date: Sat, 13 Feb 2021 22:23:39 +0000
Message-ID: <113053.patch.816000938a43@nixpkgs.nixlore.dev>
In-Reply-To: <113053@nixpkgs.nixlore.dev>
References: <113053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113053/commits/816000938a4352b2d5045c9ec8cbc7e1ebc1b035
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

verifyCargoDeps seems to keep creeping back into the repo
---
 pkgs/build-support/rust/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index dc86a7dc581f..33221297f624 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -51,11 +51,15 @@
 # case for `rustfmt`/etc from the `rust-sources).
 # Otherwise, everything from the tarball would've been built/tested.
 , buildAndTestSubdir ? null
+
+, verifyCargoDeps ? ""
 , ... } @ args:
 
 assert cargoVendorDir == null -> !(cargoSha256 == "" && cargoHash == "");
 assert buildType == "release" || buildType == "debug";
 
+assert verifyCargoDeps != "" -> throw "`verifyCargoDeps` is not needed as it is the default";
+
 let
 
   cargoDeps = if cargoVendorDir == null
