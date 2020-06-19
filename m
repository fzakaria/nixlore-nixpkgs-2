From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] tts: 2020-06-06 -> 2020-04-23
Date: Fri, 19 Jun 2020 07:41:57 +0000
Message-ID: <91083.patch.e48e63a9f62e@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/e48e63a9f62e0c8245558816e748e53ce036c45c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tts/default.nix            | 41 +++++++++++++++----
 .../python-modules/tts/loosen-deps.patch      | 31 ++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 42 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/tts/default.nix b/pkgs/development/python-modules/tts/default.nix
index 37189d5a564a..9c85fa9a196d 100644
--- a/pkgs/development/python-modules/tts/default.nix
+++ b/pkgs/development/python-modules/tts/default.nix
@@ -1,21 +1,46 @@
-{ lib, pkgs, buildPythonPackage, python3Packages, fetchFromGitHub }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, phonemizer
+, tensorboardx
+, matplotlib
+, scipy
+, pytorch
+, flask
+, attrdict
+, bokeh
+, soundfile
+, tqdm
+, librosa
+, unidecode
+, fetchpatch
+}:
 
 buildPythonPackage rec {
   pname = "tts";
-  version = "unstable-2020-06-11";
+  # until https://github.com/mozilla/TTS/issues/424 is resolved
+  # we treat released models as released versions:
+  # https://github.com/mozilla/TTS/wiki/Released-Models
+  version = "unstable-2020-04-23";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "TTS";
-    rev = "7e799d58d6b8e7c56967c54f6f45c7b3d599a660";
-    sha256 = "1xxi5n4j7xdxqmahf4vr287bblbr00dbpxmhmqg2rm1vxb9zq54r";
+    rev = "53b24625a7b898447b0cda2929503b96752d9eae";
+    sha256 = "1mcv3lfpr6dfy57af1ysf6dv6q8l7xq3b6iim10z9rn2zqsklbxf";
   };
 
   patches = [
     ./loosen-deps.patch
+    # add tts-server executable
+    # https://github.com/mozilla/TTS/pull/425
+    (fetchpatch {
+      url = "https://github.com/mozilla/TTS/commit/edf257a91363c4c58b6e1c9e1a9e7f3b0b37dd17.patch";
+      sha256 = "087hj13f9kf31i2nvwhkdx37y3qwgdxayzfpv0am5b3f5alsr6xb";
+    })
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     matplotlib
     scipy
     pytorch
@@ -26,12 +51,12 @@ buildPythonPackage rec {
     tqdm
     librosa
     unidecode
-  ] ++ (with pkgs; [ 
     phonemizer
     tensorboardx
-  ]);
+  ];
 
   preBuild = ''
+    # numba jit tries to write to its cache directory
     export HOME=$TMPDIR
   '';
 
@@ -41,6 +66,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mozilla/TTS";
     description = "Deep learning for Text to Speech";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = with maintainers; [ hexa mic92 ];
   };
 }
diff --git a/pkgs/development/python-modules/tts/loosen-deps.patch b/pkgs/development/python-modules/tts/loosen-deps.patch
index 068a7ceda97f..ee287b2fe7a2 100644
--- a/pkgs/development/python-modules/tts/loosen-deps.patch
+++ b/pkgs/development/python-modules/tts/loosen-deps.patch
@@ -1,41 +1,26 @@
-diff --git a/requirements.txt b/requirements.txt
-index 862cb22..403b702 100644
---- a/requirements.txt
-+++ b/requirements.txt
-@@ -11,4 +11,4 @@ scipy
- tqdm
- soundfile
- phonemizer
--bokeh==1.4.0
-+bokeh
 diff --git a/setup.py b/setup.py
-index a784056..ae238b4 100644
+index f92dac8..fa4a11f 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -94,8 +94,8 @@ setup(
+@@ -93,9 +93,9 @@ setup(
+     install_requires=[
          "scipy>=0.19.0",
-         "torch>=1.5",
-         "numpy>=1.16.0",
+         "torch>=0.4.1",
+-        "numpy==1.15.4",
 -        "librosa==0.6.2",
 -        "unidecode==0.4.20",
++        "numpy>=1.15.4",
 +        "librosa>=0.6.2",
 +        "unidecode>=0.4.20",
          "attrdict",
          "tensorboardX",
          "matplotlib",
-@@ -103,11 +103,14 @@ setup(
+@@ -103,7 +103,7 @@ setup(
          "flask",
          # "lws",
          "tqdm",
 -        "bokeh==1.4.0",
-+        "bokeh",
++        "bokeh>=1.4.0",
          "soundfile",
          "phonemizer @ https://github.com/bootphon/phonemizer/tarball/master",
      ],
-     dependency_links=[
-         "http://github.com/bootphon/phonemizer/tarball/master#egg=phonemizer-1.0.1"
-+    ],
-+    scripts = [
-+        'server/server.py'
-     ]
- )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b61edeb0e7de..9e2dd6ddabe1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24240,7 +24240,7 @@ in
 
   tremulous = callPackage ../games/tremulous { };
 
-  tts = with python3.pkgs; toPythonApplication tts;
+  tts = python3.pkgs.toPythonApplication tts;
 
   tuxpaint = callPackage ../games/tuxpaint { };
 
