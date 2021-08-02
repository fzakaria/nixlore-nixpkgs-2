From: "Claudio Maggioni (maggicl)" <maggicl@kolabnow.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sphinx-issues: init at 1.2.0
Date: Mon, 02 Aug 2021 11:15:36 +0000
Message-ID: <132407.patch.41417fa9c79f@nixpkgs.nixlore.dev>
In-Reply-To: <132407@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407/commits/41417fa9c79f7b39fd6fd4920b34f8c20efe2aa4
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-issues/default.nix  | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-issues/default.nix

diff --git a/pkgs/development/python-modules/sphinx-issues/default.nix b/pkgs/development/python-modules/sphinx-issues/default.nix
new file mode 100644
index 000000000000..0dd11d2a5004
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-issues/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+, setuptools
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-issues";
+  version = "1.2.0";
+
+  nativeBuildInputs = [ setuptools-scm ];
+  buildInputs = [ setuptools ];
+  propagatedBuildInputs = [ sphinx ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wq9yp66xq9scazzc05vgh1n84cyf0gl64vgf2fc1i3sdirr8ll4";
+  };
+
+  meta = with lib; {
+    description = "A Sphinx extension for linking to your project’s issue tracker";
+    homepage = "https://github.com/sloria/sphinx-issues";
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e64b45f8e633..5a4a04c163dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8335,6 +8335,8 @@ in {
 
   sphinx-inline-tabs = callPackage ../development/python-modules/sphinx-inline-tabs { };
 
+  sphinx-issues = callPackage ../development/python-modules/sphinx-issues { };
+
   sphinx-jinja = callPackage ../development/python-modules/sphinx-jinja { };
 
   sphinx-markdown-parser = callPackage ../development/python-modules/sphinx-markdown-parser { };
