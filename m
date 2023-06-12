From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] platformio (python module with fix): bump to 6.1.16
Date: Mon, 12 Jun 2023 08:30:09 +0000
Message-ID: <237313.patch.7cf4311fca1a@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313/commits/7cf4311fca1a1f247d4f4bb769c3e4e6498b0e1d
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/platformio/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/platformio/default.nix b/pkgs/development/python-modules/platformio/default.nix
index ed667ab1186a..deb292a00340 100644
--- a/pkgs/development/python-modules/platformio/default.nix
+++ b/pkgs/development/python-modules/platformio/default.nix
@@ -8,19 +8,18 @@
   spdx-license-list-data,
   substituteAll,
 }:
-
 with python3.pkgs;
 buildPythonPackage rec {
   pname = "platformio";
 
-  version = "6.1.11";
+  version = "6.1.16";
 
   # pypi tarballs don't contain tests - https://github.com/platformio/platformio-core/issues/1964
   src = fetchFromGitHub {
     owner = "platformio";
     repo = "platformio-core";
     rev = "v${version}";
-    sha256 = "sha256-NR4UyAt8q5sUGtz1Sy6E8Of7y9WrH9xpcAWzLBeDQmo=";
+    sha256 = "sha256-hZgbLUk2Krynut5uD6GMxWA+95y8ONNUmv4kaAltumk=";
   };
 
   # outputs = [ "out" ];
@@ -91,6 +90,7 @@ buildPythonPackage rec {
     "tests/misc/test_maintenance.py"
     # requires internet connection
     "tests/misc/ino2cpp/test_ino2cpp.py"
+    "tests/project/test_metadata.py"
   ];
 
   disabledTests = [
@@ -160,6 +160,7 @@ buildPythonPackage rec {
       "test_misc.py::test_ping_internet_ips"
       "test_misc.py::test_platformio_cli"
       "test_pkgmanifest.py::test_packages"
+      "test_metadata.py::test_metadata_dump"
     ]);
 
   meta = with lib; {
