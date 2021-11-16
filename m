From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mssql-jdbc: remove build.sh
Date: Tue, 16 Nov 2021 15:32:24 +0000
Message-ID: <146256.patch.3be80d16192b@nixpkgs.nixlore.dev>
In-Reply-To: <146256@nixpkgs.nixlore.dev>
References: <146256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146256/commits/3be80d16192b9b1a9c6853e2d2387015914c0858
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mssql/jdbc/builder.sh  |  6 ------
 pkgs/servers/sql/mssql/jdbc/default.nix | 16 +++++++++++++---
 2 files changed, 13 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/servers/sql/mssql/jdbc/builder.sh

diff --git a/pkgs/servers/sql/mssql/jdbc/builder.sh b/pkgs/servers/sql/mssql/jdbc/builder.sh
deleted file mode 100644
index a5ba86cb0808..000000000000
--- a/pkgs/servers/sql/mssql/jdbc/builder.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-source $stdenv/setup
-
-set -e
-
-mkdir -p $out/share/java
-cp $src $out/share/java/mssql-jdbc.jar
diff --git a/pkgs/servers/sql/mssql/jdbc/default.nix b/pkgs/servers/sql/mssql/jdbc/default.nix
index 881f014f1342..78132614bba9 100644
--- a/pkgs/servers/sql/mssql/jdbc/default.nix
+++ b/pkgs/servers/sql/mssql/jdbc/default.nix
@@ -1,15 +1,25 @@
-{lib, stdenv, fetchurl}:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "mssql-jdbc";
   version = "7.2.2";
-  builder = ./builder.sh;
 
   src = fetchurl {
-    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/${pname}-${version}.jre8.jar";
+    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
     sha256 = "09psxjy1v3khq8lcq6h9mbgyijsgawf0z2qryk1l91ypnwl8s3pg";
   };
 
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/java
+    cp $src $out/share/java/mssql-jdbc.jar
+
+    runHook postInstall
+  '';
+
   meta = {
     platforms = lib.platforms.unix;
   };
