From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.markdown-it-py: init at 0.5.6
Date: Thu, 26 Nov 2020 14:06:15 +0000
Message-ID: <105036.patch.ee342b428541@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/ee342b42854152e29065db3cbe0c2dc6499b25bf
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/markdown-it-py/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/markdown-it-py/default.nix

diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
new file mode 100644
index 000000000000..af14f12e5f45
--- /dev/null
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, attrs
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "markdown-it-py";
+  version = "0.5.6";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6143d11221495edbf71beb7e455821ae6c8f0156710a1b11812662ed6dbd165b";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python port of markdown-it. Markdown parsing, done right";
+    homepage = https://github.com/executablebooks/markdown-it-py;
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6044d88d9f9c..4fe84588971b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3680,6 +3680,8 @@ in {
   else
     callPackage ../development/python-modules/markdown/3_1.nix { };
 
+  markdown-it-py = callPackage ../development/python-modules/markdown-it-py { };
+
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
   markdownsuperscript = callPackage ../development/python-modules/markdownsuperscript { };
