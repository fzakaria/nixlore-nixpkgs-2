From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pandas: skip hanging/crashing test
Date: Tue, 30 Mar 2021 09:20:08 +0000
Message-ID: <118029.patch.2f605dff1a24@nixpkgs.nixlore.dev>
In-Reply-To: <118029@nixpkgs.nixlore.dev>
References: <118029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118029/commits/2f605dff1a24eada6eb475b061b7714d0c427852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 7fd551e192c9..156d4cd5d710 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -110,6 +110,12 @@ buildPythonPackage rec {
     "test_clipboard"
   ];
 
+  disabledTestPaths = [
+    # some test in this file either crashes python or hangs for hours
+    "tests/io/pytables/test_pytables_missing.py"
+    "tests/io/pytables/test_store.py"
+  ];
+
   # Tests have relative paths, and need to reference compiled C extensions
   # so change directory where `import .test` is able to be resolved
   preCheck = ''
