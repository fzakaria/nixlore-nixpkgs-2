From: "Olivier 'reivilibre" <olivier@librepush.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clang: init at 11.0
Date: Thu, 23 Mar 2023 14:05:42 +0000
Message-ID: <222734.patch.7173f65d1578@nixpkgs.nixlore.dev>
In-Reply-To: <222734@nixpkgs.nixlore.dev>
References: <222734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222734/commits/7173f65d15785ad3a5c40af6ad6d8bfb79de6e99
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clang/common.nix           | 25 +++++++++++++++++++
 .../python-modules/clang/default.nix          |  7 ++++++
 pkgs/top-level/python-packages.nix            |  5 ++++
 3 files changed, 37 insertions(+)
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
index 000000000000..46537015bdb0
--- /dev/null
+++ b/pkgs/development/python-modules/clang/default.nix
@@ -0,0 +1,7 @@
+self: rec {
+  clang_11 = self.callPackage ./common.nix {
+    version = "11.0";
+    sha256 = "sha256:1igqqvnm3yrzy08fz9sszn1r9hr0jkhhms4pzcgckr8zbd3ycf7q";
+  };
+  clang = clang_11;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e7f2e055eed..5683aa04a4dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1797,6 +1797,11 @@ self: super: with self; {
 
   claripy = callPackage ../development/python-modules/claripy { };
 
+  inherit (import ../development/python-modules/clang self)
+   clang_5
+   clang_11
+   clang;
+
   classify-imports = callPackage ../development/python-modules/classify-imports { };
 
   cld2-cffi = callPackage ../development/python-modules/cld2-cffi { };
