From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] Revert "lib.systems.examples: deprecate in preparation for removal"
Date: Sat, 19 Aug 2023 01:19:33 +0000
Message-ID: <250073.patch.430b92b6ba77@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/430b92b6ba7725c46c904b475f312268bc650b04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 71e9c903c1bccdb9c94f8e0e28370571815b8950.
---
 lib/systems/examples.nix    | 5 -----
 pkgs/test/cross/default.nix | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index c15539ed045e..8d9c09561ddb 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -2,10 +2,6 @@
 # `crossSystem`. They are put here for user convenience, but also used by cross
 # tests and linux cross stdenv building, so handle with care!
 { lib }:
-
-lib.warn "lib.systems.examples is deprecated; please avoid using it"
-
-(
 let
   platforms = import ./platforms.nix { inherit lib; };
 
@@ -351,4 +347,3 @@ rec {
     config = "javascript-unknown-ghcjs";
   };
 }
-)
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index c97032d1e8fc..80f9a96afcf3 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -111,7 +111,7 @@ let
   # this is a good test of a lot of tricky glibc/libgcc corner cases
   mbuffer = let
     mbuffer = pkgs.pkgsOn.aarch64.unknown.linux.gnu.mbuffer;
-    emulator = with lib.systems; (elaborate { config = "aarch64-unknown-linux-gnu"; }).emulator pkgs;
+    emulator = with lib.systems; (elaborate examples.aarch64-multiplatform).emulator pkgs;
   in
     pkgs.runCommand "test-mbuffer" {} ''
       echo hello | ${emulator} ${mbuffer}/bin/mbuffer
