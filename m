From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] sfm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:01 +0000
Message-ID: <179279.patch.c5ab4a57cbe0@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/c5ab4a57cbe080aa5efac1f882cc9b1a22fdd804
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/sfm/default.nix             | 29 +++++++++++++++++++
 pkgs/applications/misc/sfm/default.nix        | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/file-managers/sfm/default.nix
 delete mode 100644 pkgs/applications/misc/sfm/default.nix

diff --git a/pkgs/applications/file-managers/sfm/default.nix b/pkgs/applications/file-managers/sfm/default.nix
new file mode 100644
index 000000000000..800ea9419cbe
--- /dev/null
+++ b/pkgs/applications/file-managers/sfm/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, writeText, conf ? null }:
+
+stdenv.mkDerivation rec {
+  pname = "sfm";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "afify";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-VwPux6n+azpR4qDkzZJia95pJJOaFDBBoz6/VwlC0zw=";
+  };
+
+  configFile = lib.optionalString (conf!=null) (writeText "config.def.h" conf);
+
+  postPatch = lib.optionalString (conf!=null) "cp ${configFile} config.def.h";
+
+  makeFlags = [ "CC:=$(CC)" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Simple file manager";
+    homepage = "https://github.com/afify/sfm";
+    license = licenses.isc;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/applications/misc/sfm/default.nix b/pkgs/applications/misc/sfm/default.nix
deleted file mode 100644
index 800ea9419cbe..000000000000
--- a/pkgs/applications/misc/sfm/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, writeText, conf ? null }:
-
-stdenv.mkDerivation rec {
-  pname = "sfm";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "afify";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-VwPux6n+azpR4qDkzZJia95pJJOaFDBBoz6/VwlC0zw=";
-  };
-
-  configFile = lib.optionalString (conf!=null) (writeText "config.def.h" conf);
-
-  postPatch = lib.optionalString (conf!=null) "cp ${configFile} config.def.h";
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "Simple file manager";
-    homepage = "https://github.com/afify/sfm";
-    license = licenses.isc;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 150c5a698b55..e19f2073c8e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8902,7 +8902,7 @@ with pkgs;
 
   nnn = callPackage ../applications/misc/nnn { };
 
-  sfm = callPackage ../applications/misc/sfm { };
+  sfm = callPackage ../applications/file-managers/sfm { };
 
   shfm = callPackage ../applications/misc/shfm { };
 
