From: "Matt Bryant" <github@programsareproofs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functiontrace: add functiontrace-server dependency
Date: Tue, 04 Apr 2023 02:30:41 +0000
Message-ID: <224570.patch.a8e2e3613156@nixpkgs.nixlore.dev>
In-Reply-To: <224570@nixpkgs.nixlore.dev>
References: <224570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224570/commits/a8e2e361315615717a52721ef39d7b10160ced62
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for `functiontrace foo.py` to work, as
`functiontrace-server` must be in your path.
---
 pkgs/development/python-modules/functiontrace/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
index 0b34da111b36..91bb5c6d39ef 100644
--- a/pkgs/development/python-modules/functiontrace/default.nix
+++ b/pkgs/development/python-modules/functiontrace/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, functiontrace-server
 , setuptools
 , toml
 }:
@@ -20,12 +21,16 @@ buildPythonPackage rec {
     toml
   ];
 
+  # `functiontrace` needs `functiontrace-server` in its PATH, both when run as
+  # a standalone application and when imported as a python module.
+  propagatedBuildInputs = [ functiontrace-server ];
+
   pythonImportsCheck = [ "functiontrace" ];
 
   meta = with lib; {
     homepage = "https://functiontrace.com";
     description = "The Python module for Functiontrace";
     license = licenses.prosperity30;
-    maintainers = with maintainers; [ mathiassven ];
+    maintainers = with maintainers; [ mathiassven tehmatt ];
   };
 }
