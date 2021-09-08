From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] python3Packages.clang: init at 5.0 and 11.0
Date: Wed, 08 Sep 2021 05:35:09 +0000
Message-ID: <137069.patch.4f9c1873e07a@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/4f9c1873e07ab9611fd455259da3cd574da39a6a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clang/common.nix           | 25 +++++++++++++++++++
 .../python-modules/clang/default.nix          | 12 +++++++++
 pkgs/top-level/python-packages.nix            |  5 ++++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/clang/common.nix
 create mode 100644 pkgs/development/python-modules/clang/default.nix

diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
new file mode 100644
index 000000000000..238a22714592
--- /dev/null
+++ b/pkgs/development/python-modules/clang/common.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, nose
+, sha256
+, version
+}:
+
+buildPythonPackage rec {
+  inherit version;
+  pname = "clang";
+
+  src = fetchPypi {
+    inherit pname sha256 version;
+  };
+
+  checkInputs = [ nose ];
+
+  meta = with lib; {
+    description = "libclang python bindings";
+    homepage    = "https://clang.llvm.org/";
+    license     = licenses.ncsa;
+    maintainers = with maintainers; [ samuela ];
+  };
+}
diff --git a/pkgs/development/python-modules/clang/default.nix b/pkgs/development/python-modules/clang/default.nix
new file mode 100644
index 000000000000..de5b7c451b1b
--- /dev/null
+++ b/pkgs/development/python-modules/clang/default.nix
@@ -0,0 +1,12 @@
+self: rec {
+  # Used by tensorflow 2.6.0
+  clang_5 = self.callPackage ./common.nix {
+    version = "5.0";
+    sha256 = "sha256:0fiklmj68x078hzaap46q8jq691f21hzsbyl8idml8m0xnbsxk6f";
+  };
+  clang_11 = self.callPackage ./common.nix {
+    version = "11.0";
+    sha256 = "sha256:1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";
+  };
+  clang = clang_11;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 924b56765e6d..efeb0be1cf75 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1467,6 +1467,11 @@ in {
 
   ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
 
+  inherit (import ../development/python-modules/clang self)
+    clang_5
+    clang_11
+    clang;
+
   class-registry = callPackage ../development/python-modules/class-registry { };
 
   claripy =  callPackage ../development/python-modules/claripy { };
