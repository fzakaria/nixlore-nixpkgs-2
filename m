From: "Hadi" <hadilashkari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] androidenv: fix example/shell.nix to work
Date: Wed, 28 Dec 2022 18:25:36 +0000
Message-ID: <208137.patch.8767d9e03f70@nixpkgs.nixlore.dev>
In-Reply-To: <208137@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137/commits/8767d9e03f70e1251a4bb10d710317c1e57548df
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/androidenv/examples/shell.nix      | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 15021ce4eeeb..1f2a041721d9 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -6,12 +6,15 @@
     url = "https://github.com/NixOS/nixpkgs/archive/20.09.tar.gz";
     sha256 = "1wg61h4gndm3vcprdcg7rc4s1v3jkm5xd7lw8r2f67w502y94gcy";
   }),
-  pkgs ? import nixpkgsSource {},
-  pkgsi686Linux ? import nixpkgsSource { system = "i686-linux"; },*/
+  pkgs ? import nixpkgsSource {
+      config.allowUnfree = true;
+  },
+  */
 
   # If you want to use the in-tree version of nixpkgs:
-  pkgs ? import ../../../../.. {},
-  pkgsi686Linux ? import ../../../../.. { system = "i686-linux"; },
+  pkgs ? import ../../../../.. {
+      config.allowUnfree = true;
+  },
 
   config ? pkgs.config
 }:
@@ -23,14 +26,14 @@ let
   android = {
     versions = {
       tools = "26.1.1";
-      platformTools = "31.0.2";
+      platformTools = "33.0.3";
       buildTools = "30.0.3";
       ndk = [
         "22.1.7171670"
         "21.3.6528147" # LTS NDK
       ];
       cmake = "3.18.1";
-      emulator = "30.6.3";
+      emulator = "31.3.14";
     };
 
     platforms = ["23" "24" "25" "26" "27" "28" "29" "30"];
@@ -46,13 +49,13 @@ let
   };
 
   androidEnv = pkgs.callPackage "${androidEnvNixpkgs}/pkgs/development/mobile/androidenv" {
-    inherit config pkgs pkgsi686Linux;
+    inherit config pkgs;
     licenseAccepted = true;
   };*/
 
   # Otherwise, just use the in-tree androidenv:
   androidEnv = pkgs.callPackage ./.. {
-    inherit config pkgs pkgsi686Linux;
+    inherit config pkgs;
     licenseAccepted = true;
   };
 
