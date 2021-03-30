From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcp-cutter: rename from cutter
Date: Tue, 30 Mar 2021 10:22:17 +0000
Message-ID: <118041.patch.77ca695ff9a7@nixpkgs.nixlore.dev>
In-Reply-To: <118041@nixpkgs.nixlore.dev>
References: <118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118041/commits/77ca695ff9a78cbf40a334e4d601e5ac318b275f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cutter/default.nix     | 22 -------------------
 pkgs/tools/networking/tcp-cutter/default.nix | 23 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 24 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/tools/networking/cutter/default.nix
 create mode 100644 pkgs/tools/networking/tcp-cutter/default.nix

diff --git a/pkgs/tools/networking/cutter/default.nix b/pkgs/tools/networking/cutter/default.nix
deleted file mode 100644
index 8d94da7737b8..000000000000
--- a/pkgs/tools/networking/cutter/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "cutter-1.04";
-
-  src = fetchurl {
-    url = "http://www.digitage.co.uk/digitage/files/cutter/${name}.tgz";
-    sha256 = "100iy31a3njif6vh9gfsqrm14hac05rrflla275gd4rkxdlnqcqv";
-  };
-
-  installPhase = ''
-    install -D -m 0755 cutter $out/bin/tcp-cutter
-  '';
-
-  meta = with lib; {
-    description = "TCP/IP Connection cutting on Linux Firewalls and Routers";
-    homepage = "http://www.digitage.co.uk/digitage/software/linux-security/cutter";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.offline ];
-  };
-}
diff --git a/pkgs/tools/networking/tcp-cutter/default.nix b/pkgs/tools/networking/tcp-cutter/default.nix
new file mode 100644
index 000000000000..ade825dbe103
--- /dev/null
+++ b/pkgs/tools/networking/tcp-cutter/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "tcp-cutter";
+  version = "1.04";
+
+  src = fetchurl {
+    url = "http://www.digitage.co.uk/digitage/files/cutter/${pname}-${version}.tgz";
+    sha256 = "100iy31a3njif6vh9gfsqrm14hac05rrflla275gd4rkxdlnqcqv";
+  };
+
+  installPhase = ''
+    install -D -m 0755 cutter $out/bin/tcp-cutter
+  '';
+
+  meta = with lib; {
+    description = "TCP/IP Connection cutting on Linux Firewalls and Routers";
+    homepage = "http://www.digitage.co.uk/digitage/software/linux-security/cutter";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.offline ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3738b7f5eb1e..e6620c0f162f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3624,7 +3624,7 @@ in
 
   curlftpfs = callPackage ../tools/filesystems/curlftpfs { };
 
-  cutter = callPackage ../tools/networking/cutter { };
+  tcp-cutter = callPackage ../tools/networking/tcp-cutter { };
 
   cwebbin = callPackage ../development/tools/misc/cwebbin { };
 
