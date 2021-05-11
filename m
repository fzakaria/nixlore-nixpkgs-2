From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.auditwheel: add missing licenses + use pytestCheckHook
Date: Tue, 11 May 2021 17:07:14 +0000
Message-ID: <122607.patch.86d3447c7ad5@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/86d3447c7ad5b9a122bb259c01d6a8a625f70c5d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auditwheel/default.nix     | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
index 3fcbb189d283..f365c1f1834f 100644
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -4,7 +4,7 @@
 , pbr
 , pretend
 , pyelftools
-, pytest
+, pytestCheckHook
 , pythonAtLeast
 }:
 
@@ -27,18 +27,23 @@ buildPythonPackage rec {
     pyelftools
   ];
 
+  # integration tests require docker and networking
+  disabledTestPaths = [ "tests/integration" ];
+
   checkInputs = [
     pretend
-    pytest
+    pytestCheckHook
   ];
 
-  # integration tests require docker and networking
-  checkPhase = "pytest --ignore=tests/integration";
 
   meta = with lib; {
-    description = "Cross-distribution Linux wheels";
-    homepage = https://github.com/pypa/auditwheel;
-    license = licenses.mit;
+    description = "Auditing and relabeling cross-distribution Linux wheels";
+    homepage = "https://github.com/pypa/auditwheel";
+    license = with licenses; [
+      mit  # auditwheel and nibabel
+      bsd2  # from https://github.com/matthew-brett/delocate
+      bsd3  # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
+    ];
     maintainers = with maintainers; [ davhau ];
   };
 }
