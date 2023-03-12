From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python310Packages.caio: Disable failing test
Date: Sun, 12 Mar 2023 11:51:57 +0000
Message-ID: <220813.patch.1837ae56a6f4@nixpkgs.nixlore.dev>
In-Reply-To: <220813@nixpkgs.nixlore.dev>
References: <220813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220813/commits/1837ae56a6f44b65ec24585d9cec7b0389ef8daf
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The loop fixture is missing and it is unclear where it should be coming
from.
---
 pkgs/development/python-modules/caio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index a7dcab5cacd4..6416c4d364ba 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # fixture 'loop' not found
+    "test_operations_cancel_cleanly"
+  ];
+
   pythonImportsCheck = [
     "caio"
   ];
