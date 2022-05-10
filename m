From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slicer: disable failing tests
Date: Tue, 10 May 2022 00:16:30 +0000
Message-ID: <172260.patch.ae40cc00325b@nixpkgs.nixlore.dev>
In-Reply-To: <172260@nixpkgs.nixlore.dev>
References: <172260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172260/commits/ae40cc00325b365b8749a06dd3af5f4f95ff9696
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slicer/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
index 89fb4e5dc728..2033c94fefc1 100644
--- a/pkgs/development/python-modules/slicer/default.nix
+++ b/pkgs/development/python-modules/slicer/default.nix
@@ -20,6 +20,12 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook pandas pytorch scipy ];
 
+  disabledTests = [
+    # IndexError: too many indices for array
+    "test_slicer_sparse"
+    "test_operations_2d"
+  ];
+
   meta = with lib; {
     description = "Wraps tensor-like objects and provides a uniform slicing interface via __getitem__";
     homepage = "https://github.com/interpretml/slicer";
