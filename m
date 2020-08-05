From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust-cbindgen_0_14_1 -> rust-cbindgen_latest: 0.14.1 -> 0.14.3
Date: Wed, 05 Aug 2020 17:35:39 +0000
Message-ID: <94746.patch.3a9edda794bd@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746/commits/3a9edda794bd6356efec2c78a2758740e25fa86c
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox 79 requires this version

based on dc5a3f9f138fd115c83f822cfc50233073bc9c45
---
 .../networking/browsers/firefox/common.nix    |  4 +--
 .../tools/rust/cbindgen/0_14_1.nix            | 29 -------------------
 .../tools/rust/cbindgen/0_14_3.nix            | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/tools/rust/cbindgen/0_14_1.nix
 create mode 100644 pkgs/development/tools/rust/cbindgen/0_14_3.nix

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 7db7c7addfe2..506b5c70b921 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -53,7 +53,7 @@
 
 # dependencies requires for stable backports
 
-, rust-cbindgen_0_14_1
+, rust-cbindgen_latest
 
 ## other
 
@@ -100,7 +100,7 @@ let
 
 nss_pkg = if lib.versionAtLeast ffversion "74" then nss_latest else nss;
 sqlite_pkg = if lib.versionAtLeast ffversion "74" then sqlite_3_31_1 else sqlite;
-rust-cbindgen_pkg = if lib.versionAtLeast ffversion "77" then rust-cbindgen_0_14_1 else rust-cbindgen;
+rust-cbindgen_pkg = if lib.versionAtLeast ffversion "77" then rust-cbindgen_latest else rust-cbindgen;
 
 in
 
diff --git a/pkgs/development/tools/rust/cbindgen/0_14_1.nix b/pkgs/development/tools/rust/cbindgen/0_14_1.nix
deleted file mode 100644
index d96c4148ae73..000000000000
--- a/pkgs/development/tools/rust/cbindgen/0_14_1.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, rustPlatform, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rust-cbindgen";
-  version = "0.14.1";
-
-  src = fetchFromGitHub {
-    owner = "eqrion";
-    repo = "cbindgen";
-    rev = "v${version}";
-    sha256 = "0dphy7w4lgyjmj1rbj99pdql1dnfkmic78iz1jglyy6z6p3za3qj";
-  };
-
-  cargoSha256 = "13fb8cdg6r0g5jb3vaznvv5aaywrnsl2yp00h4k8028vl8jwwr79";
-
-  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
-
-  checkFlags = [
-    # https://github.com/eqrion/cbindgen/issues/338
-    "--skip test_expand"
-  ];
-
-  meta = with stdenv.lib; {
-    description = "A project for generating C bindings from Rust code";
-    homepage = https://github.com/eqrion/cbindgen;
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ andir ];
-  };
-}
diff --git a/pkgs/development/tools/rust/cbindgen/0_14_3.nix b/pkgs/development/tools/rust/cbindgen/0_14_3.nix
new file mode 100644
index 000000000000..04e07e587d7f
--- /dev/null
+++ b/pkgs/development/tools/rust/cbindgen/0_14_3.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, rustPlatform, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-cbindgen";
+  version = "0.14.3";
+
+  src = fetchFromGitHub {
+    owner = "eqrion";
+    repo = "cbindgen";
+    rev = "v${version}";
+    sha256 = "0pw55334i10k75qkig8bgcnlsy613zw2p5j4xyz8v71s4vh1a58j";
+  };
+
+  cargoSha256 = "1avdpfsylf7cdsyk0sj8xyfamj07dqxivxxwshsfckrzhizdqm50";
+
+  buildInputs = stdenv.lib.optional stdenv.isDarwin Security;
+
+  checkFlags = [
+    # https://github.com/eqrion/cbindgen/issues/338
+    "--skip test_expand"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A project for generating C bindings from Rust code";
+    homepage = https://github.com/eqrion/cbindgen;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ andir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7b81cfea80c..7de1cc206d7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8883,7 +8883,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  rust-cbindgen_0_14_1 = callPackage ../development/tools/rust/cbindgen/0_14_1.nix {
+  rust-cbindgen_latest = callPackage ../development/tools/rust/cbindgen/0_14_3.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
