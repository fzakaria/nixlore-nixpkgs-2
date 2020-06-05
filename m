From: "Thenmozhi Ali" <thenmozhi@alsejk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mat2: init at 0.11.0
Date: Fri, 05 Jun 2020 03:08:26 +0000
Message-ID: <89521.patch.b0b1d81a67f4@nixpkgs.nixlore.dev>
In-Reply-To: <89521@nixpkgs.nixlore.dev>
References: <89521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89521/commits/b0b1d81a67f4a8abe5f6f0aa210f4de6370e44dd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 10 ++++++
 pkgs/tools/graphics/mat2/default.nix | 48 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/graphics/mat2/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97123feaafc9..82e43df6d031 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1694,6 +1694,16 @@
     githubId = 4331004;
     name = "Naoya Hatta";
   };
+  Dallos = {
+    name = "Thenmozhi";
+    email = "thenmozhi@alsejk.ch";
+    github = "Dallos";
+    githubId = 11308100;
+    keys = [{
+      longkeyid = "rsa4096/0x3D03C78B39D5CC8A";
+      fingerprint = "A1F0 EA2E 3256 DBC5 9B2B  6A13 3D03 C78B 39D5 CC8A";
+    }];
+  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
diff --git a/pkgs/tools/graphics/mat2/default.nix b/pkgs/tools/graphics/mat2/default.nix
new file mode 100644
index 000000000000..1251e9df5d6b
--- /dev/null
+++ b/pkgs/tools/graphics/mat2/default.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, poppler_gi
+, gdk_pixbuf
+, librsvg
+, ffmpeg
+, exiftool
+, python3
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+let
+  inherit (python3.pkgs) mutagen pygobject3 pycairo buildPythonApplication fetchPypi;
+in buildPythonApplication rec {
+  pname = "mat2";
+  version = "0.11.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "beb99965eb41ebe022b6abed941aa0d23882e26b4b4b48f94295911a637f90ff";
+  };
+
+  # avoids AttributeError: module 'libmat2.archive' has no attribute 'ZipParser'
+  doCheck = false;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+  propagatedBuildInputs = [
+    mutagen
+    pycairo
+    pygobject3
+    librsvg
+    ffmpeg
+    exiftool
+    gobject-introspection
+    poppler_gi
+    gdk_pixbuf
+  ];
+
+  meta = {
+    description = "metadata removal tool supporting a wide range of commonly used file formats";
+    homepage = "https://0xacab.org/jvoisin/mat2";
+    license = stdenv.lib.licenses.gpl3;
+    platforms = python3.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ Dallos ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7f5bd5485b3..8aa0f13dacc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2034,6 +2034,8 @@ in
 
   massren = callPackage ../tools/misc/massren { };
 
+  mat2 = callPackage ../tools/graphics/mat2 { };
+
   medusa = callPackage ../tools/security/medusa { };
 
   megasync = libsForQt5.callPackage ../applications/misc/megasync { };
