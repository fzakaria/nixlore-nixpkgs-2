From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dosage: Use pytestCheckHook rather than py.test
Date: Tue, 03 Aug 2021 11:18:52 +0000
Message-ID: <132535.patch.b8af263f6757@nixpkgs.nixlore.dev>
In-Reply-To: <132535@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535/commits/b8af263f675720ed3fa130274f191ccdeda5e22c
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/dosage/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
index 98f9479f4b3a..f1b5784fc68f 100644
--- a/pkgs/applications/graphics/dosage/default.nix
+++ b/pkgs/applications/graphics/dosage/default.nix
@@ -9,14 +9,13 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0vmxgn9wd3j80hp4gr5iq06jrl4gryz5zgfdd2ah30d12sfcfig0";
   };
 
-  checkInputs = with python3Packages; [ pytest pytest-xdist responses ];
-  propagatedBuildInputs = with python3Packages; [ colorama imagesize lxml requests setuptools ];
+  checkInputs = with python3Packages; [ pytestCheckHook ];
 
-  disabled = python3Packages.pythonOlder "3.3";
+  propagatedBuildInputs = with python3Packages; [
+    colorama imagesize lxml requests setuptools
+  ];
 
-  checkPhase = ''
-    py.test tests/
-  '';
+  disabled = python3Packages.pythonOlder "3.3";
 
   meta = {
     description = "A comic strip downloader and archiver";
