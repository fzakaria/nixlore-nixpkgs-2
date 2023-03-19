From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/75] python3Packages: don't propagate build-platform cffi
Date: Sun, 19 Mar 2023 03:17:08 +0000
Message-ID: <221951.patch.e18c64c79a6c@nixpkgs.nixlore.dev>
In-Reply-To: <221951@nixpkgs.nixlore.dev>
References: <221951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221951/commits/e18c64c79a6c9ef1c0e626be856a2ba05b080733
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross-compilation. This had the unfortunate effect of making build-platform
cffi part of the runtime closure of all downstream packages.

On the other hand, it appears that it is not actually necessary to propagate
cffi to fix cross-compilation; instead it is enough to add it to
nativeBuildInputs.

This patch implements this change, while also reverting #200779 (my initial
attempt at fixing build-platform contamination in brotlicffi) and removing a
few other propagatedNativeBuildInputs that were unnecessarily added in #142301.
---
 .../python-modules/argon2-cffi-bindings/default.nix          | 1 +
 pkgs/development/python-modules/argon2-cffi/default.nix      | 2 +-
 pkgs/development/python-modules/bcrypt/default.nix           | 5 +----
 pkgs/development/python-modules/brotlicffi/default.nix       | 2 +-
 pkgs/development/python-modules/brotlipy/default.nix         | 2 +-
 pkgs/development/python-modules/cairosvg/default.nix         | 2 +-
 pkgs/development/python-modules/cmarkgfm/default.nix         | 2 +-
 pkgs/development/python-modules/editdistance-s/default.nix   | 2 +-
 pkgs/development/python-modules/fastpbkdf2/default.nix       | 2 +-
 pkgs/development/python-modules/liquidctl/default.nix        | 4 ----
 pkgs/development/python-modules/miniaudio/default.nix        | 2 +-
 pkgs/development/python-modules/misaka/default.nix           | 2 +-
 pkgs/development/python-modules/prox-tv/default.nix          | 2 +-
 pkgs/development/python-modules/pycares/default.nix          | 2 +-
 pkgs/development/python-modules/pycmarkgfm/default.nix       | 2 +-
 pkgs/development/python-modules/pygit2/default.nix           | 2 +-
 pkgs/development/python-modules/pykeepass/default.nix        | 2 +-
 pkgs/development/python-modules/pynacl/default.nix           | 5 +----
 pkgs/development/python-modules/python-olm/default.nix       | 2 +-
 pkgs/development/python-modules/reflink/default.nix          | 2 +-
 pkgs/development/python-modules/smbus-cffi/default.nix       | 2 +-
 pkgs/development/python-modules/soundfile/default.nix        | 2 +-
 pkgs/development/python-modules/xcffib/default.nix           | 2 +-
 pkgs/development/python-modules/xpybutil/default.nix         | 2 +-
 pkgs/development/python-modules/zstandard/default.nix        | 2 +-
 25 files changed, 24 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
index 3f1f3f86666c..1dc4337e26e6 100644
--- a/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi-bindings/default.nix
@@ -16,6 +16,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools-scm
+    cffi
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/argon2-cffi/default.nix b/pkgs/development/python-modules/argon2-cffi/default.nix
index 24e32526682f..cfd245be7ac2 100644
--- a/pkgs/development/python-modules/argon2-cffi/default.nix
+++ b/pkgs/development/python-modules/argon2-cffi/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ cffi six argon2-cffi-bindings ]
     ++ lib.optional (!isPy3k) enum34;
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     argon2-cffi-bindings
     cffi
   ];
diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index f0e23e713c3a..6922c718b68e 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     setuptools-rust
+    cffi
     rustPlatform.cargoSetupHook
     cargo
     rustc
@@ -55,10 +56,6 @@ buildPythonPackage rec {
     cffi
   ];
 
-  propagatedNativeBuildInputs = [
-    cffi
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 5e0600d343a8..6e9022021313 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     brotli
   ];
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
diff --git a/pkgs/development/python-modules/brotlipy/default.nix b/pkgs/development/python-modules/brotlipy/default.nix
index 57310eb6a0ff..3a161e7059c8 100644
--- a/pkgs/development/python-modules/brotlipy/default.nix
+++ b/pkgs/development/python-modules/brotlipy/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cffi enum34 construct ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   nativeCheckInputs = [ pytest hypothesis ];
 
diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
index 46c556818ee1..c877a4310447 100644
--- a/pkgs/development/python-modules/cairosvg/default.nix
+++ b/pkgs/development/python-modules/cairosvg/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cairocffi cssselect2 defusedxml pillow tinycss2 ];
 
-  propagatedNativeBuildInputs = [ cairocffi ];
+  nativeBuildInputs = [ cairocffi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/cmarkgfm/default.nix b/pkgs/development/python-modules/cmarkgfm/default.nix
index aaa29b577eed..15d6c8b205b0 100644
--- a/pkgs/development/python-modules/cmarkgfm/default.nix
+++ b/pkgs/development/python-modules/cmarkgfm/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-k9msdxbqkBygv9GK47aPH2v1HeCDDD8jPvc0/NUqB5k=";
   };
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
diff --git a/pkgs/development/python-modules/editdistance-s/default.nix b/pkgs/development/python-modules/editdistance-s/default.nix
index 6dd37739302f..ce9dafd895c5 100644
--- a/pkgs/development/python-modules/editdistance-s/default.nix
+++ b/pkgs/development/python-modules/editdistance-s/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "0w2qd5b6a3c3ahd0xy9ykq4wzqk0byqwdqrr26dyn8j2425j46lg";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/fastpbkdf2/default.nix b/pkgs/development/python-modules/fastpbkdf2/default.nix
index ef6e0462c353..943e01e4277a 100644
--- a/pkgs/development/python-modules/fastpbkdf2/default.nix
+++ b/pkgs/development/python-modules/fastpbkdf2/default.nix
@@ -14,9 +14,9 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ openssl ];
+  nativeBuildInputs = [ cffi ];
   nativeCheckInputs = [ pytest ];
   propagatedBuildInputs = [ cffi six ];
-  propagatedNativeBuildInputs = [ cffi ];
 
   meta = with lib; {
     homepage = "https://github.com/Ayrx/python-fastpbkdf2";
diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index bc4dcaee1a19..eb701305b0b0 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -51,10 +51,6 @@ buildPythonPackage rec {
     pillow
   ];
 
-  propagatedNativeBuildInputs = [
-    smbus-cffi
-  ];
-
   outputs = [
     "out"
     "man"
diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index 973d4b40822e..8c2ef5c2b9a8 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     CoreAudio
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
   propagatedBuildInputs = [ cffi ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/misaka/default.nix b/pkgs/development/python-modules/misaka/default.nix
index e4c807a5bf5e..891bfaf2271f 100644
--- a/pkgs/development/python-modules/misaka/default.nix
+++ b/pkgs/development/python-modules/misaka/default.nix
@@ -8,7 +8,7 @@ buildPythonPackage rec {
     sha256 = "1mzc29wwyhyardclj1vg2xsfdibg2lzb7f1azjcxi580ama55wv2";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/prox-tv/default.nix b/pkgs/development/python-modules/prox-tv/default.nix
index 869ac7457c76..59d5dedd8dca 100644
--- a/pkgs/development/python-modules/prox-tv/default.nix
+++ b/pkgs/development/python-modules/prox-tv/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage {
     nosetests --exclude=test_tvp_1d ${lib.optionalString stdenv.isDarwin " --exclude=test_tv2_1d"}
   '';
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   buildInputs = [ blas lapack ];
 
diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index 84a7cbe1ba42..c889e4f27054 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     idna
   ];
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
index 79700a7bdc7f..9ed1e20dfea8 100644
--- a/pkgs/development/python-modules/pycmarkgfm/default.nix
+++ b/pkgs/development/python-modules/pycmarkgfm/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     hash = "sha256-oPklCB54aHn33ewTiSlXgx38T0RzLure5OzGuFwsLNo=";
   };
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/pygit2/default.nix b/pkgs/development/python-modules/pygit2/default.nix
index c7e4979d1372..404f5413fdfa 100644
--- a/pkgs/development/python-modules/pygit2/default.nix
+++ b/pkgs/development/python-modules/pygit2/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     cffi
   ];
 
-  propagatedNativeBuildInputs = lib.optionals (!isPyPy) [
+  nativeBuildInputs = lib.optionals (!isPyPy) [
     cffi
   ];
 
diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index 2b482295e422..4e91950555fb 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     argon2-cffi python-dateutil
   ];
 
-  propagatedNativeBuildInputs = [ argon2-cffi ];
+  nativeBuildInputs = [ argon2-cffi ];
 
   checkPhase = ''
     ${python.interpreter} -m unittest tests.tests
diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index bd92adf25011..faffa39e3a3c 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -26,16 +26,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     sphinxHook
+    cffi
   ];
 
   buildInputs = [
     libsodium
   ];
 
-  propagatedNativeBuildInputs = [
-    cffi
-  ];
-
   propagatedBuildInputs = [
     cffi
   ];
diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
index e255a9b8915c..3ee98963ab49 100644
--- a/pkgs/development/python-modules/python-olm/default.nix
+++ b/pkgs/development/python-modules/python-olm/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage {
     future
   ];
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
diff --git a/pkgs/development/python-modules/reflink/default.nix b/pkgs/development/python-modules/reflink/default.nix
index 44106c6ca814..243ee16984b9 100644
--- a/pkgs/development/python-modules/reflink/default.nix
+++ b/pkgs/development/python-modules/reflink/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cffi ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/smbus-cffi/default.nix b/pkgs/development/python-modules/smbus-cffi/default.nix
index 1612a606f316..2cfe8f83e1b6 100644
--- a/pkgs/development/python-modules/smbus-cffi/default.nix
+++ b/pkgs/development/python-modules/smbus-cffi/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   propagatedBuildInputs = [ cffi ];
 
diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
index a6875d5edca3..c71e67791b55 100644
--- a/pkgs/development/python-modules/soundfile/default.nix
+++ b/pkgs/development/python-modules/soundfile/default.nix
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
+  nativeBuildInputs = [ cffi ];
   propagatedBuildInputs = [ numpy libsndfile cffi ];
-  propagatedNativeBuildInputs = [ cffi ];
 
   meta = {
     description = "An audio library based on libsndfile, CFFI and NumPy";
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index b4def14ff47c..e7587980336b 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ cffi ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  nativeBuildInputs = [ cffi ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index cc574c582418..72a038adace4 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   # pillow is a dependency in image.py which is not listed in setup.py
   propagatedBuildInputs = [ pillow xcffib ];
 
-  propagatedNativeBuildInputs = [ xcffib ];
+  nativeBuildInputs = [ xcffib ];
 
   # no tests
   doCheck = false;
diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 2da5ae524bb3..adfc73bbb0e5 100755
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-YT2q3XLHGxSIdCyvssOzgcOdDJu4xswVeqLV6kXMLvw=";
   };
 
-  propagatedNativeBuildInputs = [
+  nativeBuildInputs = [
     cffi
   ];
 
