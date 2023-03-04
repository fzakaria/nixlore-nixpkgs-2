From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-02
Date: Sat, 04 Mar 2023 02:19:18 +0000
Message-ID: <219446.patch.18b39c49ae51@nixpkgs.nixlore.dev>
In-Reply-To: <219446@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446/commits/18b39c49ae5194e413fc078ef9c67e353dcfb921
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/bcachefs-tools/default.nix    | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index f96ee77d9339..d6515253dde6 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -12,6 +12,7 @@
 , libaio
 , zstd
 , lz4
+, coreutils
 , python3Packages
 , util-linux
 , udev
@@ -21,17 +22,27 @@
 , getopt
 , fuse3
 , fuseSupport ? false
+, rustPlatform
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "bcachefs-tools";
-  version = "unstable-2023-01-31";
+  version = "unstable-2023-05-02";
 
   src = fetchFromGitHub {
     owner = "koverstreet";
     repo = "bcachefs-tools";
-    rev = "3c39b422acd3346321185be0ce263809e2a9a23f";
-    hash = "sha256-2ci/m4JfodLiPoWfP+QCEqlk0k48zq3mKb8Pdrtln0o=";
+    rev = "6b1f79d5df9f2735192ed1a40c711cf131d4f43e";
+    hash = "sha256-MZr+RQ45KMWARzdbYmurXc1k7DC44hAKO0WaT5Fr5pQ=";
+  };
+
+  cargoRoot = "rust-src";
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = "${src}/${cargoRoot}/Cargo.lock";
+    outputHashes = {
+     "bindgen-0.64.0" = "sha256-GNG8as33HLRYJGYe0nw6qBzq86aHiGonyynEM7gaEE4=";
+    };
   };
 
   postPatch = ''
@@ -44,7 +55,12 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     pkg-config docutils python3Packages.python makeWrapper
-  ];
+  ] ++ (with rustPlatform; [
+    cargoSetupHook
+    bindgenHook
+    rust.cargo
+    rust.rustc
+  ]);
 
   buildInputs = [
     libuuid libscrypt libsodium keyutils liburcu zlib libaio
@@ -59,11 +75,10 @@ stdenv.mkDerivation {
     rm tests/test_fuse.py
   '';
 
-  # this symlink is needed for mount -t bcachefs to work
+  # this wrap is needed for mount -t bcachefs to work
   postFixup = ''
-    ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
-    wrapProgram $out/bin/mount.bcachefs.sh \
-      --prefix PATH : ${lib.makeBinPath [ getopt util-linux ]}
+    wrapProgram $out/bin/mount.bcachefs \
+      --prefix PATH : ${lib.makeBinPath [ coreutils getopt util-linux ]}
   '';
 
   installFlags = [ "PREFIX=${placeholder "out"}" ];
