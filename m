From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idna: 3.2 -> 3.3
Date: Wed, 20 Oct 2021 07:31:57 +0000
Message-ID: <142312.patch.f4e7bb03be33@nixpkgs.nixlore.dev>
In-Reply-To: <142312@nixpkgs.nixlore.dev>
References: <142312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142312/commits/f4e7bb03be33188803d07bc797c4f88ea4d72f32
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/idna/default.nix           | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index cb8636f135a8..d819f70e5bc7 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -6,18 +6,25 @@
 
 buildPythonPackage rec {
   pname = "idna";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "467fbad99067910785144ce333826c71fb0e63a425657295239737f7ecd125f3";
+    sha256 = "sha256-nWQ/8KVbdi1c2xJLjqqZxmMi4hV7aRYLwyeW6CQ2Dm0=";
   };
 
-  checkInputs = [ pytestCheckHook ];
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  meta = {
-    homepage = "https://github.com/kjd/idna/";
+  pythonImportsCheck = [
+    "idna"
+  ];
+
+  meta = with lib; {
     description = "Internationalized Domain Names in Applications (IDNA)";
-    license = lib.licenses.bsd3;
+    homepage = "https://github.com/kjd/idna/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
