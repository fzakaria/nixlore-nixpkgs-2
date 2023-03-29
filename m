From: "Joshua Campbell" <me@joshuadcampbell.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: adding aprutil and linking libcypto
Date: Wed, 29 Mar 2023 21:36:06 +0000
Message-ID: <223803.patch.9325558ea0b6@nixpkgs.nixlore.dev>
In-Reply-To: <223803@nixpkgs.nixlore.dev>
References: <223803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223803/commits/9325558ea0b66db3b6951752571b510d3c33b7dc
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Davinci complained that libcrypt.so.1 was missing so linked libcrypto.so.1.0
libcryt had a dependency on aprutil
---
 pkgs/applications/video/davinci-resolve/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 39af3876bf6f..c519d5254c3c 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -17,6 +17,7 @@
 , libarchive
 , libxcrypt
 , python2
+, aprutil
 }:
 
 let
@@ -127,6 +128,7 @@ let
             addOpenGLRunpath "$program"
           fi
         done
+        ln -s $out/libs/libcrypto.so.1.1 $out/libs/libcrypt.so.1
       '';
     }
   );
@@ -159,6 +161,7 @@ buildFHSUserEnv {
     python2
     # currently they want python 3.6 which is EOL
     #python3
+    aprutil
   ];
 
   runScript = "${bash}/bin/bash ${
