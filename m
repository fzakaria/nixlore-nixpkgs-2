From: "1010" <1010@alsejk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mat2: init at 0.11.0
Date: Thu, 11 Jun 2020 22:01:32 +0000
Message-ID: <90160.patch.98b8073624e4@nixpkgs.nixlore.dev>
In-Reply-To: <90160@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160/commits/98b8073624e438fb06a58845cb54d1252ddcf3fe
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
index e16a7ed02f80..9225faba2cc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1694,6 +1694,16 @@
     githubId = 4331004;
     name = "Naoya Hatta";
   };
+  Dallos = {
+    name = "1010";
+    email = "1010@alsejk.ch";
+    github = "Dallos";
+    githubId = 11308100;
+    keys = [{
+      longkeyid = "ed25519/0x708709C99802E961";
+      fingerprint = "EB5E 6CD0 3C59 41CC 3724  97DE 7087 09C9 9802 E961";
+    }];
+  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
diff --git a/pkgs/tools/graphics/mat2/default.nix b/pkgs/tools/graphics/mat2/default.nix
new file mode 100644
index 000000000000..a7550d467892
--- /dev/null
+++ b/pkgs/tools/graphics/mat2/default.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, poppler_gi
+, gdk-pixbuf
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
+    gdk-pixbuf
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
index 544fd90b24e8..fdc34838cf1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3123,6 +3123,8 @@ in
 
   magic-vlsi = callPackage ../applications/science/electronics/magic-vlsi { };
 
+  mat2 = callPackage ../tools/graphics/mat2 {};
+
   mcrcon = callPackage ../tools/networking/mcrcon {};
 
   rage = callPackage ../tools/security/rage {
