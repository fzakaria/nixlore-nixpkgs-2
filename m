From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Install node_modules to app dir so jsdom is visible
Date: Sat, 12 Nov 2022 21:28:49 +0000
Message-ID: <200941.patch.c0918eec7f51@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/c0918eec7f51b8527b30c08e1d42f46825858e2b
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/keyoxide-web/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/keyoxide-web/default.nix b/pkgs/servers/web-apps/keyoxide-web/default.nix
index bab3e1d58a80..bb82b395f4c6 100644
--- a/pkgs/servers/web-apps/keyoxide-web/default.nix
+++ b/pkgs/servers/web-apps/keyoxide-web/default.nix
@@ -31,13 +31,16 @@ in
     '';
 
     # Perform custom build phases in package.json
-    #yarn --offline add jsdom --cache-folder ${offlineCache} --modules-folder node_modules
+    # jsdom needs to be installed from the yarn cache
     buildPhase = ''
       export HOME=$(mktemp -d)
       yarn --offline run build
     '';
 
     # Manual install similar to Dockerfile method
+    # Must copy across node_modules in order to make jsdom available.
+    # Can remove this once ncc can handle jsdom appropriately.
+    # https://github.com/jsdom/jsdom/issues/2508
     installPhase = ''
       mkdir $out
       cp -r package.json $out
@@ -45,10 +48,9 @@ in
       cp -r content $out
       cp -r views $out
       cp -r static $out
+      cp -r node_modules $out
     '';
 
-    # Need to install jsdom somehow
-
     doDist = false;
 
     meta = with lib; {
