From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python310Packages.pdoc: Disable failing tests
Date: Sun, 12 Mar 2023 11:51:59 +0000
Message-ID: <220813.patch.09291c87c9db@nixpkgs.nixlore.dev>
In-Reply-To: <220813@nixpkgs.nixlore.dev>
References: <220813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220813/commits/09291c87c9dbf770ee30272bdfe52af460504a1d
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and allow local networking on darwin, so the tests can spawn a
webserver.
---
 pkgs/development/python-modules/pdoc/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
index cee9238dcb36..a6a7da582679 100644
--- a/pkgs/development/python-modules/pdoc/default.nix
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -46,11 +46,16 @@ buildPythonPackage rec {
     # This test seems to be sensitive to ordering of dictionary items and the version of dependencies.
     # the only difference between the stored snapshot and the produced documentation is a debug javascript comment
     "html-demopackage_dir"
+    # snapshot tests mismatch with latest pygments version
+    "test_snapshots"
   ];
+
   pytestFlagsArray = [
     ''-m "not slow"'' # skip tests marked slow
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "pdoc" ];
 
   meta = with lib; {
