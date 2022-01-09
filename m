From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ortools: 9.1 -> 9.2
Date: Sun, 09 Jan 2022 16:44:20 +0000
Message-ID: <154160.patch.a234a8e3e5d3@nixpkgs.nixlore.dev>
In-Reply-To: <154160@nixpkgs.nixlore.dev>
References: <154160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154160/commits/a234a8e3e5d302b93335b8876abecc19945b4831
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/or-tools/default.nix  | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
index ca3e4a243691..1c32eaeb3119 100644
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ b/pkgs/development/libraries/science/math/or-tools/default.nix
@@ -3,10 +3,9 @@
 , fetchFromGitHub
 , cmake
 , abseil-cpp
-, bzip2
-, zlib
 , lsb-release
 , which
+, pkg-config
 , protobuf
 , cbc
 , ensureNewerSourcesForZipFilesHook
@@ -31,13 +30,13 @@ stdenv.mkDerivation rec {
   # obviously don't want to do this so instead we provide the
   # dependencies straight from nixpkgs and use the make build method.
 
-  # Cbc is linked against bzip2 and declares this in its pkgs-config file,
-  # but this makefile doesn't use pkgs-config, so we also have to add lbz2
+  # Cbc is linked against bzip2 and some other stuff and declares this in
+  # its pkgs-config file, but this makefile doesn't use pkgs-config, so
+  # we add that too
   configurePhase = ''
     substituteInPlace makefiles/Makefile.third_party.unix.mk \
       --replace 'COINUTILS_LNK = $(STATIC_COINUTILS_LNK)' \
-                'COINUTILS_LNK = $(STATIC_COINUTILS_LNK) -lbz2'
-
+                "COINUTILS_LNK = $(STATIC_COINUTILS_LNK) $(pkg-config --libs cbc)"
     cat <<EOF > Makefile.local
       UNIX_ABSL_DIR=${abseil-cpp}
       UNIX_PROTOBUF_DIR=${protobuf}
@@ -61,6 +60,7 @@ stdenv.mkDerivation rec {
     substituteInPlace ortools/linear_solver/samples/simple_mip_program.cc \
       --replace 'SCIP' 'CBC'
   '';
+
   makeFlags = [
     "prefix=${placeholder "out"}"
     "PROTOBUF_PYTHON_DESC=${python.pkgs.protobuf}/${python.sitePackages}/google/protobuf/descriptor_pb2.py"
@@ -84,13 +84,13 @@ stdenv.mkDerivation rec {
     lsb-release
     swig4
     which
+    pkg-config
     ensureNewerSourcesForZipFilesHook
     python.pkgs.setuptools
     python.pkgs.wheel
   ];
   buildInputs = [
-    zlib
-    bzip2
+    cbc
     python
   ];
   propagatedBuildInputs = [
