From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] lib.systems.examples: deprecate in preparation for removal
Date: Sat, 19 Aug 2023 01:19:32 +0000
Message-ID: <250073.patch.45a701d0f772@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/45a701d0f772ad9315057c73ce7c12bcc427e44c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix    | 5 +++++
 pkgs/test/cross/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8d9c09561ddb..c15539ed045e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -2,6 +2,10 @@
 # `crossSystem`. They are put here for user convenience, but also used by cross
 # tests and linux cross stdenv building, so handle with care!
 { lib }:
+
+lib.warn "lib.systems.examples is deprecated; please avoid using it"
+
+(
 let
   platforms = import ./platforms.nix { inherit lib; };
 
@@ -347,3 +351,4 @@ rec {
     config = "javascript-unknown-ghcjs";
   };
 }
+)
diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 80f9a96afcf3..c97032d1e8fc 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -111,7 +111,7 @@ let
   # this is a good test of a lot of tricky glibc/libgcc corner cases
   mbuffer = let
     mbuffer = pkgs.pkgsOn.aarch64.unknown.linux.gnu.mbuffer;
-    emulator = with lib.systems; (elaborate examples.aarch64-multiplatform).emulator pkgs;
+    emulator = with lib.systems; (elaborate { config = "aarch64-unknown-linux-gnu"; }).emulator pkgs;
   in
     pkgs.runCommand "test-mbuffer" {} ''
       echo hello | ${emulator} ${mbuffer}/bin/mbuffer
