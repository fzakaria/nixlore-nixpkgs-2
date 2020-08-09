From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbolator: init at 1.0.2
Date: Sun, 09 Aug 2020 22:08:53 +0000
Message-ID: <95022.patch.e63dc8ec07c8@nixpkgs.nixlore.dev>
In-Reply-To: <95022@nixpkgs.nixlore.dev>
References: <95022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95022/commits/e63dc8ec07c84a44c4a55ad9f7233db4d9d2096f
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Elliott Villars <elliottvillars@gmail.com>
---
 pkgs/tools/misc/symbolator/default.nix | 30 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/symbolator/default.nix

diff --git a/pkgs/tools/misc/symbolator/default.nix b/pkgs/tools/misc/symbolator/default.nix
new file mode 100644
index 000000000000..bb350a665e89
--- /dev/null
+++ b/pkgs/tools/misc/symbolator/default.nix
@@ -0,0 +1,30 @@
+{ lib, python27Packages }:
+
+python27Packages.buildPythonApplication rec {
+  pname = "symbolator";
+  version = "1.0.2";
+
+  src = python27Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "cb25c11443536bdd9a998ed2245e143c406591b96ed236d2f2c43941f566752a";
+  };
+
+  #This module does not contain any tests.
+  doCheck = false;
+
+  buildInputs = with python27Packages; [ setuptools ];
+
+  propagatedBuildInputs = with python27Packages; [
+    pygtk
+    sphinx
+    pycairo
+    hdlparse
+  ];
+
+  meta = with lib; {
+    homepage = "https://kevinpt.github.io/symbolator/";
+    description = "A component diagramming tool for VHDL and Verilog";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elliottvillars ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86b3b6972603..4b09678f74f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25432,6 +25432,8 @@ in
 
   symmetrica = callPackage ../applications/science/math/symmetrica {};
 
+  symbolator = callPackage ../tools/misc/symbolator { };
+
   sympow = callPackage ../development/libraries/science/math/sympow { };
 
   ipopt = callPackage ../development/libraries/science/math/ipopt { };
