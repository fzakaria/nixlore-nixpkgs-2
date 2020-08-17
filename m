From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] liborigin: init at 3.0.0
Date: Mon, 17 Aug 2020 08:13:51 +0000
Message-ID: <95661.patch.a8b071d1f9af@nixpkgs.nixlore.dev>
In-Reply-To: <95661@nixpkgs.nixlore.dev>
References: <95661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95661/commits/a8b071d1f9afbc54cd510c6437fd3f18135400b4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/liborigin/default.nix           | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/liborigin/default.nix

diff --git a/pkgs/development/libraries/liborigin/default.nix b/pkgs/development/libraries/liborigin/default.nix
new file mode 100644
index 000000000000..a4faecc256da
--- /dev/null
+++ b/pkgs/development/libraries/liborigin/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, fetchurl
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liborigin";
+  version = "3.0.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/liborigin/liborigin/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
+    sha256 = "19i05x9fgjvcwc0l1by3l2n1ag6qfbvwkpqap6mx3bnlz3w0grmy";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A library for reading OriginLab OPJ project files";
+    homepage = "https://sourceforge.net/projects/liborigin/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.doronbehar ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59aaa5f02067..f961adcf2699 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21163,6 +21163,8 @@ in
 
   libowfat = callPackage ../development/libraries/libowfat { };
 
+  liborigin = callPackage ../development/libraries/liborigin { };
+
   librecad = libsForQt5.callPackage ../applications/misc/librecad { };
 
   libreoffice = hiPrio libreoffice-still;
