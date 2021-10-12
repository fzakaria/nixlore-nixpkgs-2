From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gvm-tools: disable sending tests
Date: Tue, 12 Oct 2021 08:49:44 +0000
Message-ID: <141347.patch.a98569d9d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <141347@nixpkgs.nixlore.dev>
References: <141347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141347/commits/a98569d9d6dcf274d85d910a999e4090cab1211f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gvm-tools/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gvm-tools/default.nix b/pkgs/development/python-modules/gvm-tools/default.nix
index 6c946b826252..8d3d4f240bd5 100644
--- a/pkgs/development/python-modules/gvm-tools/default.nix
+++ b/pkgs/development/python-modules/gvm-tools/default.nix
@@ -43,7 +43,14 @@ buildPythonPackage rec {
     })
   ];
 
-  pythonImportsCheck = [ "gvmtools" ];
+  disabledTests = [
+    # Don't test sending
+    "SendTargetTestCase"
+  ];
+
+  pythonImportsCheck = [
+    "gvmtools"
+  ];
 
   meta = with lib; {
     description = "Collection of APIs that help with remote controlling a Greenbone Security Manager";
