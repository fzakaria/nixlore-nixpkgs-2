From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/69] pythonPackages.google_crc32c: 1.0.0 -> 1.1.0, rename to fit other google packages
Date: Wed, 06 Jan 2021 00:45:07 +0000
Message-ID: <108536.patch.2ff9969a9725@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/2ff9969a9725f9f42983baa2d3ced742f5c01124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-crc32c/default.nix  | 31 -------------------
 .../python-modules/google_crc32c/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-crc32c/default.nix
 create mode 100644 pkgs/development/python-modules/google_crc32c/default.nix

diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
deleted file mode 100644
index fbed406cebce..000000000000
--- a/pkgs/development/python-modules/google-crc32c/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, buildPythonPackage, isPy3k, fetchFromGitHub, cffi, crc32c, pytestCheckHook }:
-
-buildPythonPackage rec {
-  pname = "google-crc32c";
-  version = "1.0.0";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "googleapis";
-    repo = "python-crc32c";
-    rev = "v${version}";
-    sha256 = "0n3ggsxmk1fhq0kz6p5rcj4gypfb05i26fcn7lsawakgl7fzxqyl";
-  };
-
-  buildInputs = [ crc32c  ];
-  propagatedBuildInputs = [ cffi ];
-
-  LDFLAGS = "-L${crc32c}/lib";
-  CFLAGS = "-I${crc32c}/include";
-
-  checkInputs = [ pytestCheckHook crc32c ];
-  pythonImportsCheck = [ "google_crc32c" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/googleapis/python-crc32c";
-    description = "Wrapper the google/crc32c hardware-based implementation of the CRC32C hashing algorithm";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ freezeboy ];
-  };
-}
diff --git a/pkgs/development/python-modules/google_crc32c/default.nix b/pkgs/development/python-modules/google_crc32c/default.nix
new file mode 100644
index 000000000000..aaf16d9e7c82
--- /dev/null
+++ b/pkgs/development/python-modules/google_crc32c/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, fetchFromGitHub, cffi, crc32c, pytestCheckHook }:
+
+buildPythonPackage rec {
+  pname = "google-crc32c";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "python-crc32c";
+    rev = "v${version}";
+    sha256 = "0vbidg9yrv9k8xvk8rl43lsf4cg3dci4a9k4srwwrchbxivz1gr6";
+  };
+
+  buildInputs = [ crc32c ];
+
+  propagatedBuildInputs = [ cffi ];
+
+  LDFLAGS = "-L${crc32c}/lib";
+  CFLAGS = "-I${crc32c}/include";
+
+  checkInputs = [ pytestCheckHook crc32c ];
+
+  pythonImportsCheck = [ "google_crc32c" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/googleapis/python-crc32c";
+    description = "Wrapper the google/crc32c hardware-based implementation of the CRC32C hashing algorithm";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ freezeboy SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e9ee4d23a0e..bb03ae13bf65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2605,7 +2605,7 @@ in {
 
   google-compute-engine = callPackage ../tools/virtualization/google-compute-engine { };
 
-  google-crc32c = callPackage ../development/python-modules/google-crc32c {
+  google_crc32c = callPackage ../development/python-modules/google_crc32c {
     inherit (pkgs) crc32c;
   };
 
