From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.fusesoc: init at 1.12.0
Date: Sat, 28 Jan 2023 20:33:57 +0000
Message-ID: <213222.patch.bd0320abd1ea@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222/commits/bd0320abd1ea986d0ddb10d1ca8c4287fa2f920a
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fusesoc/default.nix        | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/fusesoc/default.nix

diff --git a/pkgs/development/python-modules/fusesoc/default.nix b/pkgs/development/python-modules/fusesoc/default.nix
new file mode 100644
index 000000000000..f7a56bc517d4
--- /dev/null
+++ b/pkgs/development/python-modules/fusesoc/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+
+, verilog
+, verilator
+, gnumake
+, gcc
+
+, edalize
+, pyparsing
+, pyyaml
+, simplesat
+, ipyxact
+
+, setuptools-scm
+}:
+buildPythonPackage rec {
+  pname = "fusesoc";
+  version = "1.12.0";
+
+  propagatedBuildInputs = [ edalize pyparsing pyyaml simplesat ipyxact verilog verilator gnumake gcc ];
+  nativeBuildInputs = [ setuptools-scm ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hHDBQmCxcdwEtbisqOSB78fE3TkLv4opcdTDMHlWxYA=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/olofk/fusesoc";
+    description = "A package manager and build tools for HDL code";
+    maintainers = with maintainers; [ genericnerdyusername ];
+    license = licenses.bsd3;
+  };
+}
+
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb8059a3487c..1f9120404f09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3627,6 +3627,8 @@ self: super: with self; {
 
   fusepy = callPackage ../development/python-modules/fusepy { };
 
+  fusesoc = callPackage ../development/python-modules/fusesoc { };
+
   future = callPackage ../development/python-modules/future { };
 
   future-fstrings = callPackage ../development/python-modules/future-fstrings { };
