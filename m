From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ociTools: make os & arch default to builder system's values
Date: Tue, 13 Jul 2021 01:04:30 +0000
Message-ID: <130061.patch.e196e5c429ea@nixpkgs.nixlore.dev>
In-Reply-To: <130061@nixpkgs.nixlore.dev>
References: <130061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130061/commits/e196e5c429eaa56b23d8d9959f8fbad30266ec04
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/oci-tools/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
index 52805d9e086a..35fb35df2481 100644
--- a/pkgs/build-support/oci-tools/default.nix
+++ b/pkgs/build-support/oci-tools/default.nix
@@ -1,11 +1,16 @@
 { lib, writeText, runCommand, writeReferencesToFile }:
 
+let
+  currentSystemSplit = lib.splitString "-" builtins.currentSystem;
+  currentOS = lib.last currentSystemSplit;
+  currentArch = lib.head currentSystemSplit;
+in
 {
   buildContainer =
     { args
     , mounts ? {}
-    , os ? "linux"
-    , arch ? "x86_64"
+    , os ? currentOS
+    , arch ? currentArch
     , readonly ? false
     , extraOciConfig ? {}
     }:
