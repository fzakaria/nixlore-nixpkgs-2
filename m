From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/modules: Custom type for nice level
Date: Thu, 13 May 2021 15:50:25 +0000
Message-ID: <122847.patch.d69c89ed4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847/commits/d69c89ed4ebcd86bff8deecf77a99cc2c64d86bd
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 lib/types.nix                                             | 2 ++
 nixos/modules/services/backup/btrbk.nix                   | 2 +-
 nixos/modules/services/computing/foldingathome/client.nix | 2 +-
 nixos/modules/services/misc/nix-daemon.nix                | 2 +-
 nixos/modules/services/networking/bee.nix                 | 2 +-
 nixos/modules/services/networking/freenet.nix             | 2 +-
 nixos/modules/services/networking/icecream/daemon.nix     | 2 +-
 7 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index a0be2ff3a452..5767308313de 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -270,6 +270,8 @@ rec {
         s32 = sign 32 4294967296;
       };
 
+    niceness = types.ints.between (-20) 19;
+
     # Alias of u16 for a port number
     port = ints.u16;
 
diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 13ddde9f9443..e7c94942d6f5 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -68,7 +68,7 @@ in
       };
       daemonNiceLevel = mkOption {
         description = "Niceness for local instances of btrbk. Also applies to remote ones connecting via ssh when positive.";
-        type = types.ints.between (-20) 19;
+        type = types.niceness;
         default = 10;
       };
       ioSchedulingClass = mkOption {
diff --git a/nixos/modules/services/computing/foldingathome/client.nix b/nixos/modules/services/computing/foldingathome/client.nix
index fbef6a04b16d..15c2848acf9a 100644
--- a/nixos/modules/services/computing/foldingathome/client.nix
+++ b/nixos/modules/services/computing/foldingathome/client.nix
@@ -50,7 +50,7 @@ in
     };
 
     daemonNiceLevel = mkOption {
-      type = types.ints.between (-20) 19;
+      type = types.niceness;
       default = 0;
       description = ''
         Daemon process priority for FAHClient.
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 133e96da0ec8..da1898e311e9 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -176,7 +176,7 @@ in
       };
 
       daemonNiceLevel = mkOption {
-        type = types.int;
+        type = types.niceness;
         default = 0;
         description = ''
           Nix daemon process priority. This priority propagates to build processes.
diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
index 8a77ce23ab4d..473fced9f0a8 100644
--- a/nixos/modules/services/networking/bee.nix
+++ b/nixos/modules/services/networking/bee.nix
@@ -35,7 +35,7 @@ in {
       };
 
       daemonNiceLevel = mkOption {
-        type = types.int;
+        type = types.niceness;
         default = 0;
         description = ''
           Daemon process priority for bee.
diff --git a/nixos/modules/services/networking/freenet.nix b/nixos/modules/services/networking/freenet.nix
index cc845efacb11..5225ec0a4b3d 100644
--- a/nixos/modules/services/networking/freenet.nix
+++ b/nixos/modules/services/networking/freenet.nix
@@ -29,7 +29,7 @@ in
       };
 
       daemonNiceLevel = mkOption {
-        type = types.int;
+        type = types.niceness;
         default = 10;
         description = "Set the nice level for the Freenet daemon";
       };
diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
index f948d6b9ca2d..84961a902b5a 100644
--- a/nixos/modules/services/networking/icecream/daemon.nix
+++ b/nixos/modules/services/networking/icecream/daemon.nix
@@ -76,7 +76,7 @@ in {
       };
 
       daemonNiceLevel = mkOption {
-        type = types.int;
+        type = types.niceness;
         default = 5;
         description = ''
           The level of niceness to use.
