From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gftp: move/reclassify it to applications
Date: Sat, 07 Aug 2021 16:36:53 +0000
Message-ID: <133029.patch.5e03f9e8e0c4@nixpkgs.nixlore.dev>
In-Reply-To: <133029@nixpkgs.nixlore.dev>
References: <133029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133029/commits/5e03f9e8e0c41ac1c4a8ad3b0078663e504ef82a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gftp/default.nix | 25 +++++++++++++++++++
 pkgs/tools/networking/gftp/default.nix        | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/networking/gftp/default.nix
 delete mode 100644 pkgs/tools/networking/gftp/default.nix

diff --git a/pkgs/applications/networking/gftp/default.nix b/pkgs/applications/networking/gftp/default.nix
new file mode 100644
index 000000000000..ab956a45b492
--- /dev/null
+++ b/pkgs/applications/networking/gftp/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchurl, gtk2, readline, ncurses, gettext, openssl, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "gftp";
+  version = "2.0.19";
+
+  src = fetchurl {
+    url = "https://www.gftp.org/gftp-${version}.tar.bz2";
+    sha256 = "1z8b26n23k0sjbxgrix646b06cnpndpq7cbcj0ilsvvdx5ms81jk";
+  };
+
+  postPatch = ''
+    sed -i -e '/<stropts.h>/d' lib/pty.c
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk2 readline ncurses gettext openssl ];
+
+  meta = {
+    description = "GTK-based FTP client";
+    homepage = "http://www.gftp.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/gftp/default.nix b/pkgs/tools/networking/gftp/default.nix
deleted file mode 100644
index ab956a45b492..000000000000
--- a/pkgs/tools/networking/gftp/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchurl, gtk2, readline, ncurses, gettext, openssl, pkg-config }:
-
-stdenv.mkDerivation rec {
-  pname = "gftp";
-  version = "2.0.19";
-
-  src = fetchurl {
-    url = "https://www.gftp.org/gftp-${version}.tar.bz2";
-    sha256 = "1z8b26n23k0sjbxgrix646b06cnpndpq7cbcj0ilsvvdx5ms81jk";
-  };
-
-  postPatch = ''
-    sed -i -e '/<stropts.h>/d' lib/pty.c
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 readline ncurses gettext openssl ];
-
-  meta = {
-    description = "GTK-based FTP client";
-    homepage = "http://www.gftp.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 298c197e175b..4dc2ff145366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5147,7 +5147,7 @@ in
 
   gexiv2 = callPackage ../development/libraries/gexiv2 { };
 
-  gftp = callPackage ../tools/networking/gftp { };
+  gftp = callPackage ../applications/networking/gftp { };
 
   gfbgraph = callPackage ../development/libraries/gfbgraph { };
 
