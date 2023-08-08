From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.tests.tkinter: init
Date: Tue, 08 Aug 2023 06:51:53 +0000
Message-ID: <247868.patch.ca499f6965b5@nixpkgs.nixlore.dev>
In-Reply-To: <247868@nixpkgs.nixlore.dev>
References: <247868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247868/commits/ca499f6965b5db2aede9734706e288f4d6012fe8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/tests.nix  |  4 ++++
 .../python/tests/test_tkinter/default.nix       | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/tests/test_tkinter/default.nix

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 4ba1b757c3f6..d2bab1b0c8d3 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -114,6 +114,10 @@ let
       nix-pythonprefix-mypy = callPackage ./tests/test_nix_pythonprefix {
         interpreter = python;
       };
+      # Make sure tkinter is importable. See https://github.com/NixOS/nixpkgs/issues/238990
+      tkinter = callPackage ./tests/test_tkinter {
+        interpreter = python;
+      };
     }
   );
 
diff --git a/pkgs/development/interpreters/python/tests/test_tkinter/default.nix b/pkgs/development/interpreters/python/tests/test_tkinter/default.nix
new file mode 100644
index 000000000000..67e67d2d1e97
--- /dev/null
+++ b/pkgs/development/interpreters/python/tests/test_tkinter/default.nix
@@ -0,0 +1,17 @@
+{ interpreter, writeText, runCommand }:
+
+let
+
+  pythonEnv = interpreter.withPackages(ps: [
+    ps.tkinter
+  ]);
+
+  pythonScript = writeText "myscript.py" ''
+    import tkinter
+    print(tkinter)
+  '';
+
+in runCommand "${interpreter.name}-tkinter-test" {} ''
+  ${pythonEnv}/bin/python ${pythonScript}
+  touch $out
+''
