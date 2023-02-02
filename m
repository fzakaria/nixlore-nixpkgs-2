From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zipfile36: no longer used nor usable by any supported interpreter
Date: Thu, 02 Feb 2023 18:19:52 +0000
Message-ID: <214232.patch.81dc0f8c9490@nixpkgs.nixlore.dev>
In-Reply-To: <214232@nixpkgs.nixlore.dev>
References: <214232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214232/commits/81dc0f8c949014d0ace8c74c4bd82222947e2ea8
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zipfile36/default.nix      | 32 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zipfile36/default.nix

diff --git a/pkgs/development/python-modules/zipfile36/default.nix b/pkgs/development/python-modules/zipfile36/default.nix
deleted file mode 100644
index d9ddf6e66a3f..000000000000
--- a/pkgs/development/python-modules/zipfile36/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, python
-, isPy3k
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "zipfile36";
-  version = "0.1.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a78a8dddf4fa114f7fe73df76ffcce7538e23433b7a6a96c1c904023f122aead";
-  };
-
-  checkPhase = ''
-    ${python.interpreter} -m unittest test_zipfile.py
-  '';
-
-  # Only works with Python 3.x.
-  # Not supposed to be used with 3.6 and up.
-  disabled = !(isPy3k && (pythonOlder "3.6"));
-
-  meta = {
-    description = "Read and write ZIP files - backport of the zipfile module from Python 3.6";
-    homepage = "https://gitlab.com/takluyver/zipfile36";
-    license = lib.licenses.psfl;
-    maintainers = [ lib.maintainers.fridh ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c56ae45f278f..3ca8170ac756 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12614,8 +12614,6 @@ self: super: with self; {
 
   zimports = callPackage ../development/python-modules/zimports { };
 
-  zipfile36 = callPackage ../development/python-modules/zipfile36 { };
-
   zipp = callPackage ../development/python-modules/zipp { };
 
   zipstream = callPackage ../development/python-modules/zipstream { };
