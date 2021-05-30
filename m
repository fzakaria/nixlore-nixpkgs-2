From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Sun, 30 May 2021 14:06:00 +0000
Message-ID: <124961.patch.c15ec12620e2@nixpkgs.nixlore.dev>
In-Reply-To: <124961@nixpkgs.nixlore.dev>
References: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961/commits/c15ec12620e2c28f6763c2fb7ea832ab167fd284
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 244572f79e80..abd5ff334104 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -1,8 +1,10 @@
-{ fetchgit, fetchurl, lib, runCommand, cargo, jq }:
+{ fetchgit, fetchurl, lib, runCommand, cargo, jq, writeTextFile }:
 
 {
   # Cargo lock file
-  lockFile
+  lockFile ? null
+  # or Cargo lock text
+, lockText ? null
 
   # Hashes for git dependencies.
 , outputHashes ? {}
@@ -21,7 +23,9 @@ let
         sha = builtins.elemAt parts 3;
       } // lib.optionalAttrs (rev != null) { inherit rev; };
 
-  packages = (builtins.fromTOML (builtins.readFile lockFile)).package;
+  finalLockText = if lockText != null then lockText else (builtins.readFile lockFile);
+  finalLockFile = if lockFile != null then lockFile else (writeTextFile { name = "Cargo.lock"; text = lockText; });
+  packages = (builtins.fromTOML finalLockText).package;
 
   # There is no source attribute for the source package itself. But
   # since we do not want to vendor the source package anyway, we can
@@ -138,7 +142,7 @@ let
   vendorDir = runCommand "cargo-vendor-dir" {} ''
     mkdir -p $out/.cargo
 
-    ln -s ${lockFile} $out/Cargo.lock
+    ln -s ${finalLockFile} $out/Cargo.lock
 
     cat > $out/.cargo/config <<EOF
     [source.crates-io]
