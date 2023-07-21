From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Init unixODBCDrivers.msodbc17 darwin
Date: Fri, 21 Jul 2023 10:24:56 +0000
Message-ID: <244648.patch.39cbfd0f8e73@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/39cbfd0f8e7370f85b2d3212a505675d0ca0ed6c
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs a bit of patching
---
 .../libraries/unixODBCDrivers/default.nix     | 66 ++++++-------------
 .../unixODBCDrivers/msodbc/darwin.nix         | 37 +++++++++++
 .../unixODBCDrivers/msodbc/default.nix        |  7 ++
 .../unixODBCDrivers/msodbc/linux.nix          | 56 ++++++++++++++++
 4 files changed, 121 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/msodbc/default.nix
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/msodbc/linux.nix

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index d29ea557b1f2..0027748d4026 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -1,4 +1,23 @@
-{ fetchurl, stdenv, unixODBC, cmake, postgresql, mariadb, sqlite, zlib, libxml2, dpkg, lib, openssl, libkrb5, libuuid, patchelf, libiconv, fetchFromGitHub }:
+{
+  fetchurl,
+  stdenv,
+  unixODBC,
+  cmake,
+  postgresql,
+  mariadb,
+  sqlite,
+  zlib,
+  libxml2,
+  dpkg,
+  lib,
+  openssl,
+  libkrb5,
+  libuuid,
+  patchelf,
+  libiconv,
+  fetchFromGitHub,
+  callPackage,
+}:
 
 # I haven't done any parameter tweaking.. So the defaults provided here might be bad
 
@@ -136,50 +155,7 @@
     };
   };
 
-  msodbcsql17 = stdenv.mkDerivation rec {
-    pname = "msodbcsql17";
-    version = "${versionMajor}.${versionMinor}.${versionAdditional}-1";
-
-    versionMajor = "17";
-    versionMinor = "7";
-    versionAdditional = "1.1";
-
-    src = fetchurl {
-      url = "https://packages.microsoft.com/debian/10/prod/pool/main/m/msodbcsql17/msodbcsql${versionMajor}_${version}_amd64.deb";
-      sha256 = "0vwirnp56jibm3qf0kmi4jnz1w7xfhnsfr8imr0c9hg6av4sk3a6";
-    };
-
-    nativeBuildInputs = [ dpkg patchelf ];
-
-    unpackPhase = "dpkg -x $src ./";
-    buildPhase = "";
-
-    installPhase = ''
-      mkdir -p $out
-      mkdir -p $out/lib
-      cp -r opt/microsoft/msodbcsql${versionMajor}/lib64 opt/microsoft/msodbcsql${versionMajor}/share $out/
-    '';
-
-    postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ unixODBC openssl libkrb5 libuuid stdenv.cc.cc ]} \
-        $out/lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}
-    '';
-
-    passthru = {
-      fancyName = "ODBC Driver 17 for SQL Server";
-      driver = "lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}";
-    };
-
-    meta = with lib; {
-      broken = stdenv.isDarwin;
-      description = "ODBC Driver 17 for SQL Server";
-      homepage = "https://docs.microsoft.com/en-us/sql/connect/odbc/linux-mac/installing-the-microsoft-odbc-driver-for-sql-server?view=sql-server-2017";
-      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-      license = licenses.unfree;
-      platforms = platforms.linux;
-      maintainers = with maintainers; [ spencerjanssen ];
-    };
-  };
+  msodbcsql17 = callPackage ./msodbc {};
 
   redshift = stdenv.mkDerivation rec {
     pname = "redshift-odbc";
diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
new file mode 100644
index 000000000000..b402e9e450d4
--- /dev/null
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
@@ -0,0 +1,37 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+}:
+let
+  currentSystem = stdenv.hostPlatform.system;
+  specs = {
+    x86_64-darwin = {
+      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.9.1.1-amd64.tar.gz";
+      sha256 = "14qdcgl40h8ah6qhwzpbddpcy9f3jsl4m5pd0y3frgkz31ddgab2";
+    };
+    aarch64-darwin = {
+      url = "https://download.microsoft.com/download/1/9/A/19AF548A-6DD3-4B48-88DC-724E9ABCEB9A/msodbcsql17-17.9.1.1-arm64.tar.gz";
+      sha256 = "1bmyyv25zrvhszm7fd37w5ys9aqgmvlb12vngnp3cq16xyz3z4x7";
+    };
+  };
+  spec = specs.${currentSystem} or (throw "Unsupported darwin platform");
+in stdenv.mkDerivation {
+  pname = "msodbc17";
+  version = "17.9.1.1";
+  src = fetchurl spec;
+  installPhase = ''
+    mkdir $out
+    cp -r . $out
+    rm $out/odbcinst.ini
+  '';
+
+  meta = with lib;{
+    description = "ODBC Driver for Microsoft(R) SQL Server(R) 17";
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/default.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/default.nix
new file mode 100644
index 000000000000..ee368177728a
--- /dev/null
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/default.nix
@@ -0,0 +1,7 @@
+{
+  callPackage,
+  stdenv,
+}:
+if stdenv.isDarwin
+then (callPackage ./darwin.nix {})
+else (callPackage ./linux.nix {})
diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/linux.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/linux.nix
new file mode 100644
index 000000000000..b960e8a675ce
--- /dev/null
+++ b/pkgs/development/libraries/unixODBCDrivers/msodbc/linux.nix
@@ -0,0 +1,56 @@
+{
+  dpkg,
+  fetchurl,
+  lib,
+  libkrb5,
+  libuuid ,
+  openssl,
+  patchelf,
+  stdenv,
+  unixODBC,
+}:
+
+stdenv.mkDerivation rec {
+    pname = "msodbcsql17";
+    version = "${versionMajor}.${versionMinor}.${versionAdditional}-1";
+
+    versionMajor = "17";
+    versionMinor = "7";
+    versionAdditional = "1.1";
+
+    src = fetchurl {
+      url = "https://packages.microsoft.com/debian/10/prod/pool/main/m/msodbcsql17/msodbcsql${versionMajor}_${version}_amd64.deb";
+      sha256 = "0vwirnp56jibm3qf0kmi4jnz1w7xfhnsfr8imr0c9hg6av4sk3a6";
+    };
+
+    nativeBuildInputs = [ dpkg patchelf ];
+
+    unpackPhase = "dpkg -x $src ./";
+    buildPhase = "";
+
+    installPhase = ''
+      mkdir -p $out
+      mkdir -p $out/lib
+      cp -r opt/microsoft/msodbcsql${versionMajor}/lib64 opt/microsoft/msodbcsql${versionMajor}/share $out/
+    '';
+
+    postFixup = ''
+      patchelf --set-rpath ${lib.makeLibraryPath [ unixODBC openssl libkrb5 libuuid stdenv.cc.cc ]} \
+        $out/lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}
+    '';
+
+    passthru = {
+      fancyName = "ODBC Driver 17 for SQL Server";
+      driver = "lib/libmsodbcsql-${versionMajor}.${versionMinor}.so.${versionAdditional}";
+    };
+
+    meta = with lib; {
+      broken = stdenv.isDarwin;
+      description = "ODBC Driver 17 for SQL Server";
+      homepage = "https://docs.microsoft.com/en-us/sql/connect/odbc/linux-mac/installing-the-microsoft-odbc-driver-for-sql-server?view=sql-server-2017";
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ spencerjanssen ];
+    };
+  }
