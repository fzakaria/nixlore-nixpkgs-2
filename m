From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fix: use fetchpatch
Date: Sat, 22 Aug 2020 20:01:08 +0000
Message-ID: <96028.patch.e22577261ac3@nixpkgs.nixlore.dev>
In-Reply-To: <96028@nixpkgs.nixlore.dev>
References: <96028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96028/commits/e22577261ac3b38990c2e663620a6f0ec3523cf4
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picamera/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/picamera/default.nix b/pkgs/development/python-modules/picamera/default.nix
index c7a23652acce..be5b62af61b7 100644
--- a/pkgs/development/python-modules/picamera/default.nix
+++ b/pkgs/development/python-modules/picamera/default.nix
@@ -2,10 +2,15 @@
 , buildPythonPackage
 , numpy
 , fetchPypi
+, fetchpatch
 }:
 let
   pname = "picamera";
   version = "1.13";
+  removeCustomInstallCommandPatch = fetchpatch {
+    url = "https://github.com/waveform80/picamera/commit/c145015837caf512cdef777894b8c203998c1359.patch";
+    sha256 = "0m9s3nrrqkalpywl8zjbcji1nbgf97c4biigil4v2gmpg4gc94b5";
+  };
 in
 buildPythonPackage rec {
   inherit pname version;
@@ -16,7 +21,7 @@ buildPythonPackage rec {
   };
 
   patches = [
-    https://github.com/waveform80/picamera/commit/c145015837caf512cdef777894b8c203998c1359.patch
+    removeCustomInstallCommandPatch
   ];
   propagatedBuildInputs = [ numpy ];
 
