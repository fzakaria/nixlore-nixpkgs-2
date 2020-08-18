From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/awesome: add wrapped awesome to systemPackages
Date: Tue, 18 Aug 2020 12:48:03 +0000
Message-ID: <95750.patch.a05a815e0722@nixpkgs.nixlore.dev>
In-Reply-To: <95750@nixpkgs.nixlore.dev>
References: <95750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95750/commits/a05a815e07220012b89314d2ebd290ac3dc4ef85
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets user start awesome in the same way as the display-manager would do,
including luaPaths.
---
 .../services/x11/window-managers/awesome.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
index 089e9f769f0a..033f01d0272d 100644
--- a/nixos/modules/services/x11/window-managers/awesome.nix
+++ b/nixos/modules/services/x11/window-managers/awesome.nix
@@ -11,9 +11,13 @@ let
     " --search " + (getLuaPath path "share") +
     " --search " + (getLuaPath path "lib")
   );
-in
-
-{
+  awesomeWrapped = pkgs.buildEnv {
+    name = "awesome-wrapper";
+    paths = [ (writeScriptBin "awesome" ''
+      exec ${awesome}/bin/awesome ${lib.optionalString cfg.noArgb "--no-argb"} ${makeSearchPath cfg.luaModules} "$@"
+    '')];
+  };
+in {
 
   ###### interface
 
@@ -55,12 +59,12 @@ in
       { name = "awesome";
         start =
           ''
-            ${awesome}/bin/awesome ${lib.optionalString cfg.noArgb "--no-argb"} ${makeSearchPath cfg.luaModules} &
+            ${awesomeWrapped}/bin/.awesome-wrapped &
             waitPID=$!
           '';
       };
 
-    environment.systemPackages = [ awesome ];
+    environment.systemPackages = [ awesomeWrapped ];
 
   };
 }
