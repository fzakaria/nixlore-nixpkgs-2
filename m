From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 14:52:49 +0000
Message-ID: <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
In-Reply-To: <149376@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376/commits/bd18b7894382b533e20b94f0797dfa6d41d62cf9
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/markdownify/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/markdownify/default.nix

diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
new file mode 100644
index 000000000000..3bbc6ed5470c
--- /dev/null
+++ b/pkgs/development/python-modules/markdownify/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage
+, beautifulsoup4
+, six
+, flake8
+, pytestCheckHook
+, lib
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  name = "markdownify";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    owner = "matthewwithanm";
+    repo = "python-markdownify";
+    rev = version;
+    sha256 = "xT7LNyfzEbO4xLFbdVEL0soMrFvurTcxENetXODycYs=";
+  };
+
+  propagatedBuildInputs = [ beautifulsoup4 six ];
+
+  nativeBuildInputs =  [ flake8 ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "markdownify" ];
+
+  meta = with lib; {
+    description = "Convert HTML to Markdown";
+    homepage = "https://github.com/matthewwithanm/python-markdownify";
+    license = licenses.mit;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee2cc85022da..a9a4e8cf352a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4689,6 +4689,8 @@ in {
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
+  markdownify = callPackage ../development/python-modules/markdownify { };
+
   markdownsuperscript = callPackage ../development/python-modules/markdownsuperscript { };
 
   markerlib = callPackage ../development/python-modules/markerlib { };
