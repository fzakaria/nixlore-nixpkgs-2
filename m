From: "Shlok Datye" <shlok@quant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] haskellPackages.streamly-archive: improve unbreak
Date: Sat, 29 Apr 2023 18:49:43 +0000
Message-ID: <228965.patch.28419a442d5e@nixpkgs.nixlore.dev>
In-Reply-To: <228965@nixpkgs.nixlore.dev>
References: <228965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228965/commits/28419a442d5ea6f112eb2e530dac6bafbff0d1b7
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         |  8 ++++++++
 .../haskell-modules/configuration-nix.nix            | 12 ++----------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e8f9742fb3a5..d9b57dca4846 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -409,6 +409,14 @@ self: super: {
   # 2022-02-14: Strict upper bound: https://github.com/psibi/streamly-bytestring/issues/30
   streamly-bytestring = dontCheck (doJailbreak super.streamly-bytestring);
 
+  # The package requires streamly == 0.9.*.
+  # (We can remove this once the assert starts failing.)
+  streamly-archive = super.streamly-archive.override {
+    streamly =
+      assert (builtins.compareVersions pkgs.haskellPackages.streamly.version "0.9.0" < 0);
+        pkgs.haskellPackages.streamly_0_9_0;
+  };
+
   # The package requires streamly == 0.9.*.
   # (We can remove this once the assert starts failing.)
   streamly-lmdb = super.streamly-lmdb.override {
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4cf519d3f5ff..ebb5bd072e89 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -903,16 +903,8 @@ self: super: builtins.intersectAttrs super {
     })
     (self.generateOptparseApplicativeCompletions [ "pnbackup" ] super.pinboard-notes-backup);
 
-  streamly-archive = super.streamly-archive.override {
-    # The package requires streamly == 0.9.*.
-    # (We can remove this once the assert starts failing.)
-    streamly =
-      assert (builtins.compareVersions pkgs.haskellPackages.streamly.version "0.9.0" < 0);
-        pkgs.haskellPackages.streamly_0_9_0;
-
-    # Pass the correct libarchive into the package.
-    archive = pkgs.libarchive;
-  };
+  # Pass the correct libarchive into the package.
+  streamly-archive = super.streamly-archive.override { archive = pkgs.libarchive; };
 
   # Pass the correct lmdb into the package.
   streamly-lmdb = super.streamly-lmdb.override { lmdb = pkgs.lmdb; };
