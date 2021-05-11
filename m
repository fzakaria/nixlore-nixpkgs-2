From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.auditwheel: fix undeclared patchelf dependency
Date: Tue, 11 May 2021 17:07:15 +0000
Message-ID: <122607.patch.796d1ac99912@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607/commits/796d1ac9991256bccb8f53f00e6190c50f44f0c6
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auditwheel/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
index f365c1f1834f..dfdcb381ed2c 100644
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, patchelf
 , pbr
 , pretend
 , pyelftools
@@ -35,6 +36,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  makeWrapperArgs = [
+    ''--prefix PATH : ${patchelf}/bin''
+  ];
 
   meta = with lib; {
     description = "Auditing and relabeling cross-distribution Linux wheels";
