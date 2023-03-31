From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.miniaudio: unvendor miniaudio
Date: Fri, 31 Mar 2023 21:31:20 +0000
Message-ID: <224134.patch.fa0d4b174e8b@nixpkgs.nixlore.dev>
In-Reply-To: <224134@nixpkgs.nixlore.dev>
References: <224134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224134/commits/fa0d4b174e8b2ca211959141a5b1f67cd20972aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniaudio/default.nix | 10 ++++++++++
 pkgs/top-level/python-packages.nix                    |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index bd640980f07d..ccfab47ce1d1 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
+, miniaudio
 , cffi
 , pytestCheckHook
 , AudioToolbox
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     hash = "sha256-vNh9BupU6T+Gfa8fdt8r3/vqtTtfVDyrxM9GkFUcDcI=";
   };
 
+  postPatch = ''
+    rm -r miniaudio
+    ln -s ${miniaudio} miniaudio
+    substituteInPlace build_ffi_module.py \
+      --replace "miniaudio/stb_vorbis.c" "miniaudio/extras/stb_vorbis.c";
+    substituteInPlace miniaudio.c \
+      --replace "miniaudio/stb_vorbis.c" "miniaudio/extras/stb_vorbis.c";
+  '';
+
   buildInputs = lib.optionals stdenv.isDarwin [
     AudioToolbox
     CoreAudio
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2311f6b64082..b9a1842daa32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6021,6 +6021,7 @@ self: super: with self; {
   minexr = callPackage ../development/python-modules/minexr { };
 
   miniaudio = callPackage ../development/python-modules/miniaudio {
+    inherit (pkgs) miniaudio;
     inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox CoreAudio;
   };
 
