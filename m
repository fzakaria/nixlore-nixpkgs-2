From: "Florian" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 20 Mar 2022 08:13:12 +0000
Message-ID: <164944.patch.e56a280abda6@nixpkgs.nixlore.dev>
In-Reply-To: <164944@nixpkgs.nixlore.dev>
References: <164944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164944/commits/e56a280abda6cb50670800e2d43fcd93d23b12de
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pyzbar/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
index b25e708ed149..4ba523f6b21a 100644
--- a/pkgs/development/python-modules/pyzbar/default.nix
+++ b/pkgs/development/python-modules/pyzbar/default.nix
@@ -18,11 +18,12 @@ buildPythonPackage rec {
   # find_library doesn't return an absolute path
   # https://github.com/NixOS/nixpkgs/issues/7307
   postPatch = ''
-    substituteInPlace pyzbar/zbar_library.py --replace "find_library('zbar')" "'${zbar.lib}/lib/libzbar.so.0'"
+    substituteInPlace pyzbar/zbar_library.py \
+      --replace "find_library('zbar')" "'${lib.getLib zbar}/lib/libzbar.so.0'"
   '';
 
   disabledTests = [
-    #  find_library has been replaced by a hardcoded path
+    # find_library has been replaced by a hardcoded path
     # the test fails due to find_library not called
     "test_found_non_windows"
     "test_not_found_non_windows"
@@ -31,7 +32,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pyzbar" ];
 
   meta = with lib; {
-    description = "Read one-dimensional barcodes and QR codes from Python 2 and 3 using the zbar library.";
+    description = "Read one-dimensional barcodes and QR codes from Python using the zbar library.";
     homepage = "https://github.com/NaturalHistoryMuseum/pyzbar";
     license = licenses.mit;
     maintainers = with maintainers; [ gador ];
