From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.objsize: init at 0.6.1
Date: Fri, 27 Jan 2023 04:08:02 +0000
Message-ID: <212892.patch.22ad974ea97a@nixpkgs.nixlore.dev>
In-Reply-To: <212892@nixpkgs.nixlore.dev>
References: <212892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212892/commits/22ad974ea97a4459bb526189d2a33ec21a7cde74
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/objsize/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/objsize/default.nix

diff --git a/pkgs/development/python-modules/objsize/default.nix b/pkgs/development/python-modules/objsize/default.nix
new file mode 100644
index 000000000000..18efa2b3494a
--- /dev/null
+++ b/pkgs/development/python-modules/objsize/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "objsize";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "liran-funaro";
+    repo = pname;
+    rev = version;
+    hash = "sha256-FgRB7EENwNOlC7ynIRxcwucoywNjko494s75kOp5O+w=";
+  };
+
+  meta = with lib; {
+    description = "Traversal over objects subtree and calculate the total size";
+    homepage = "https://github.com/liran-funaro/objsize";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ocfox ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ce5080662a8..b75004ac6228 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6516,6 +6516,8 @@ self: super: with self; {
 
   objax = callPackage ../development/python-modules/objax { };
 
+  objsize = callPackage ../development/python-modules/objsize { };
+
   objgraph = callPackage ../development/python-modules/objgraph {
     # requires both the graphviz package and python package
     graphvizPkgs = pkgs.graphviz;
