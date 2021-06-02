From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] typedb: using fetchurl instead of fetchTarball now
Date: Wed, 02 Jun 2021 09:35:26 +0000
Message-ID: <125350.patch.05b06cfd921a@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/05b06cfd921a4b405b265205b69c88f6a53094a3
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index c767b0616180..1dd94c4b8101 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, openjdk,typedbHome ? "~/.typedb_home", fetchzip}:
+{ stdenv, lib, openjdk,typedbHome ? "~/.typedb_home", fetchzip, fetchurl}:
 
 let 
   typedbVersion = "2.1.1";
@@ -12,6 +12,10 @@ let
     url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
     sha256 = "15nwm2dr68p67c2xcqigs66gd679j1zr72gqv7qxgvflwyvyz8fb";
   };
+  linuxSrcUrl = fetchurl {
+    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
+    sha256 = "00wvkiahmrys32ckp6r59bbrzfd7jzsphniyjdj4p9bh7k339gn2";
+  };
   windowsSrc = fetchzip {
     url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";
     sha256 = "0vd66gfshkg697z07nhy957mwqzlli4r4pmn67hx58n9mkg024kq";
@@ -22,7 +26,7 @@ let
   };
   srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
               else if stdenv.isDarwin          then macSrc
-                                               else linuxSrc ;
+                                               else linuxSrcUrl ;
   javaPatch = ''
         20c20
         < JAVA_BIN=java
@@ -42,6 +46,8 @@ stdenv.mkDerivation rec {
   buildDepends = [ openjdk ];
 
   installPhase = ''
+    ls
+    tar -xf typedb-all-linux-2.1.1.tar.gz
     echo "here"
     ls -lah 
     echo "--"
