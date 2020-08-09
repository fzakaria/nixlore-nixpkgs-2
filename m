From: "Elliott Villars" <elliottvillars@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] symbolator: init at 1.0.2
Date: Sun, 09 Aug 2020 21:41:04 +0000
Message-ID: <95020.patch.147b293c3e90@nixpkgs.nixlore.dev>
In-Reply-To: <95020@nixpkgs.nixlore.dev>
References: <95020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95020/commits/147b293c3e909288c92af1a2d9d9ef37c8e71dd2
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
index bdffee7a7564..c9d287ff5ade 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25428,6 +25428,8 @@ in
 
   symmetrica = callPackage ../applications/science/math/symmetrica {};
 
+  symbolator = callPackage ../tools/misc/symbolator { };
+
   sympow = callPackage ../development/libraries/science/math/sympow { };
 
   ipopt = callPackage ../development/libraries/science/math/ipopt { };
