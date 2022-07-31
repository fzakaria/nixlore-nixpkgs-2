From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snappymail: init at 2.17.0
Date: Sun, 31 Jul 2022 08:07:48 +0000
Message-ID: <184167.patch.6b9494f949e2@nixpkgs.nixlore.dev>
In-Reply-To: <184167@nixpkgs.nixlore.dev>
References: <184167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184167/commits/6b9494f949e2b71464463c723468068d2a1c6dda
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/snappymail/default.nix | 37 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/snappymail/default.nix

diff --git a/pkgs/servers/snappymail/default.nix b/pkgs/servers/snappymail/default.nix
new file mode 100644
index 000000000000..d26497d0e75c
--- /dev/null
+++ b/pkgs/servers/snappymail/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchurl, writeText
+, dataPath ? "/var/lib/snappymail" }:
+stdenv.mkDerivation rec {
+  pname = "snappymail";
+  version = "2.17.0";
+
+  src = fetchurl {
+    url = "https://github.com/the-djmaze/snappymail/releases/download/v${version}/snappymail-${version}.tar.gz";
+    sha256 = "sha256-Z8By/X4IheOyCT7F4KArBN+CFUTcSn0VZchcYhAJsCU=";
+  };
+
+  sourceRoot = "snappymail";
+
+  includeScript = writeText "include.php" ''
+    <?php
+
+    # the trailing `/` is important here
+    define('APP_DATA_FOLDER_PATH', '${dataPath}/');
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r ../* $out
+    rm -rf $out/{data,env-vars,_include.php}
+    cp ${includeScript} $out/include.php
+  '';
+
+  meta = with lib; {
+    description = "Simple, modern & fast web-based email client";
+
+    homepage = "https://snappymail.eu";
+    downloadPage = "https://github.com/the-djmaze/snappymail/releases";
+    license = licenses.agpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mic92 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88e312888cf1..3a407b398d9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21148,6 +21148,8 @@ with pkgs;
 
   snappy = callPackage ../development/libraries/snappy { };
 
+  snappymail = callPackage ../servers/snappymail { };
+
   snow = callPackage ../tools/security/snow { };
 
   snowcrash = callPackage ../tools/security/snowcrash { };
