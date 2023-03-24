From: "Hiram Tanner" <indianrunner@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fls: init at 2022-10-25
Date: Fri, 24 Mar 2023 09:37:43 +0000
Message-ID: <222870.patch.b2f6329d592d@nixpkgs.nixlore.dev>
In-Reply-To: <222870@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870/commits/b2f6329d592d742c1a34640c00c4b92969a77db5
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed unnessesary diff

removed whitespace

some refinements

set available platform to only linux
---
 pkgs/tools/misc/fls/default.nix            | 62 ++++++++++++++++++++++
 pkgs/tools/misc/fls/update-cargo-lock.diff | 43 +++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/tools/misc/fls/default.nix
 create mode 100644 pkgs/tools/misc/fls/update-cargo-lock.diff

diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
new file mode 100644
index 000000000000..4b58f69aa06c
--- /dev/null
+++ b/pkgs/tools/misc/fls/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+}:
+
+with import <nixpkgs>
+{
+  overlays = [
+    (import (fetchFromGitHub {
+      owner = "oxalica";
+      repo = "rust-overlay";
+      rev = "fbc7ae3f14d32e78c0e8d7865f865cc28a46b232";
+      sha256 = "sha256-R6borgcKeyMIjjPeeYsfo+mT8UdS+OwwbhhStdCfEjg=";
+    }))
+  ];
+};
+let
+  rustPlatform = makeRustPlatform {
+    cargo = rust-bin.nightly.latest.default;
+    rustc = rust-bin.nightly.latest.default;
+  };
+in
+rustPlatform.buildRustPackage rec {
+  pname = "fls";
+  version = "8ef20e65c91e92bf22eff588ed57a19c3ed067b8";
+
+  src = fetchFromGitHub {
+    owner = "saethlin";
+    repo = pname;
+    rev = "${version}";
+    sha256 = "sha256-+dO439SZyo4mEogwVqmoMB702neKwFGxHz5yAlfouGQ=";
+  };
+
+  # Cargo.lock is outdated
+  cargoPatches = [ ./update-cargo-lock.diff ];
+
+  cargoSha256 = "sha256-MfcrmolPKka9MHCCCvvzRZXC2vl0/XYUz5Bq0C9J5p0=";
+
+  buildNoDefaultFeatures = true;
+
+  outputs = [ "out" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fastest ls in the west";
+    longDescription = ''
+      fls and lsd are both great ls-like Rust programs, but they're
+      slower than the system ls and about 10x the code size. Plus you
+      can't actually replace your ls with one of them, because some
+      software relies on parsing the output of ls. But even as a user
+      experience improvement, I think other projects tell the wrong
+      story; modern software does not need to be larger or slower.
+    '';
+    changelog = "https://github.com/saethlin/fls/commits/master";
+    homepage = "https://github.com/saethlin/fls";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ _2gn ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/misc/fls/update-cargo-lock.diff b/pkgs/tools/misc/fls/update-cargo-lock.diff
new file mode 100644
index 000000000000..2d0dc5050c62
--- /dev/null
+++ b/pkgs/tools/misc/fls/update-cargo-lock.diff
@@ -0,0 +1,43 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 1815754..ca71395 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -10,9 +10,9 @@ checksum = "bef38d45163c2f1dde094a7dfd33ccf595c92905c8f8f4fdc18d06fb1037718a"
+ 
+ [[package]]
+ name = "compiler_builtins"
+-version = "0.1.75"
++version = "0.1.89"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "c6e3183e88f659a862835db8f4b67dbeed3d93e44dd4927eef78edb1c149d784"
++checksum = "9fc9c2080d347a2c316518840ac9194644a9993dfa1e9778ef38979a339f5d8b"
+ 
+ [[package]]
+ name = "fls"
+@@ -26,9 +26,9 @@ dependencies = [
+ 
+ [[package]]
+ name = "libc"
+-version = "0.2.126"
++version = "0.2.140"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "349d5a591cd28b49e1d1037471617a32ddcda5731b99419008085f72d5a53836"
++checksum = "99227334921fae1a979cf0bfdfcc6b3e5ce376ef57e16fb6fb3ea2ed6095f80c"
+ 
+ [[package]]
+ name = "sc"
+@@ -38,9 +38,9 @@ checksum = "010e18bd3bfd1d45a7e666b236c78720df0d9a7698ebaa9c1c559961eb60a38b"
+ 
+ [[package]]
+ name = "unicode-width"
+-version = "0.1.9"
++version = "0.1.10"
+ source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "3ed742d4ea2bd1176e236172c8429aaf54486e7ac098db29ffe6529e0ce50973"
++checksum = "c0edd1e5b14653f783770bce4a4dabb4a5108a5370a5f5d8cfe8710c361f6c8b"
+ 
+ [[package]]
+ name = "veneer"
+-- 
+2.38.1
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a454d9730f8..8aa528e1e6e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7402,6 +7402,8 @@ with pkgs;
     binutils = binutils-unwrapped;
   };
 
+  fls = callPackage ../tools/misc/fls { };
+
   fltrdr = callPackage ../tools/misc/fltrdr {
     icu = icu63;
   };
