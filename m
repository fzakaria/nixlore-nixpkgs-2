From: "JeffreyBenjaminBrown" <jeffbrown.the@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc3-plugins: init at 3.11.1
Date: Sat, 23 Oct 2021 02:31:56 +0000
Message-ID: <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626/commits/ea717c7b8f9ff2fbc1e10e73684d25ab1850bd06
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../libraries/sc3-plugins/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/libraries/sc3-plugins/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1484e0156d56..c57b0bfccd6c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5230,6 +5230,12 @@
     githubId = 9425955;
     name = "Jean-François Labonté";
   };
+  jeffBrown = {
+    name = "Jeffrey Benjamin Brown";
+    email = "jeffbrown.the@gmail.com";
+    github = "JeffreyBenjaminBrown";
+    githubId = 8900687;
+  };
   jensbin = {
     email = "jensbin+git@pm.me";
     github = "jensbin";
diff --git a/pkgs/development/libraries/sc3-plugins/default.nix b/pkgs/development/libraries/sc3-plugins/default.nix
new file mode 100644
index 000000000000..8013476ee175
--- /dev/null
+++ b/pkgs/development/libraries/sc3-plugins/default.nix
@@ -0,0 +1,41 @@
+# Based on
+# https://gist.github.com/gosub/a42e265ec38d9df203d6
+
+{ stdenv, lib, fetchgit,
+  cmake,
+  supercollider, fftw, libsndfile }:
+
+stdenv.mkDerivation {
+
+  name = "sc3-plugins";
+  version = "3.11.1";
+
+  meta = with lib; {
+    description = "Synths and other tools for SuperCollider";
+    homepage = "https://supercollider.github.io/";
+    license = "GPL version 2.0";
+    branch = "Version-3.11.1";
+    platforms = lib.platforms.linux;
+    maintainers = [ maintainers.jeffBrown ];
+  };
+
+  src = fetchgit {
+    url = "https://github.com/supercollider/sc3-plugins";
+    rev = "209cf4ffdcc9181b37aedbf4902e4b4d4090d505"; # This is an ordinary git commit hash, the one corresponding to tag "Version-3.11.1".
+    sha256 = "1cy7g2mvmikml4dg6v4fzw6qr2yv9c94531iwxp501fr9j6z5jh8";
+      # To determine this sha256 value, I first supplied a garbage one
+      # and ran `nix-build -L` in the folder containing this file.
+      # The resulting error suggested this one.
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ cmake
+                  supercollider
+                  fftw
+                  libsndfile ];
+
+  cmakeFlags = [
+    "-DSUPERNOVA=OFF"
+    "-DSC_PATH=${supercollider}/include/SuperCollider"
+    "-DFFTW3F_LIBRARY=${fftw}/lib/" ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b94c4ab10bd0..eb912090b094 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13549,6 +13549,8 @@ with pkgs;
 
   supercollider_scel = supercollider.override { useSCEL = true; };
 
+  sc3-plugins = callPackage ../development/libraries/sc3-plugins { };
+
   taktuk = callPackage ../applications/networking/cluster/taktuk { };
 
   tcl = tcl-8_6;
