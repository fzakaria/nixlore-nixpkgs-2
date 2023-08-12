From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librosa: fix scipy tests
Date: Sat, 12 Aug 2023 20:09:02 +0000
Message-ID: <248772.patch.6f3ed99752ee@nixpkgs.nixlore.dev>
In-Reply-To: <248772@nixpkgs.nixlore.dev>
References: <248772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248772/commits/6f3ed99752eefdfafb68bcbfe08edf8ad4d59f8a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index b00c895fd785..c60545029d53 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -28,6 +28,7 @@
 , pytestCheckHook
 , resampy
 , samplerate
+, fetchpatch
 }:
 
 buildPythonPackage rec {
@@ -47,6 +48,13 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/librosa/librosa/commit/12dee8eabed7df14c5622b52c05393ddfeb11f4b.patch";
+      sha256 = "sha256-JxTXU0Mc+QYpsafjoGLaIccD7EdCYJvIVianeosYpw4=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "--cov-report term-missing --cov librosa --cov-report=xml " ""
