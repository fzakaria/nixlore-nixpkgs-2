From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-tables: init at 0.4.1
Date: Thu, 27 Oct 2022 17:45:14 +0000
Message-ID: <198094.patch.d04a430166ec@nixpkgs.nixlore.dev>
In-Reply-To: <198094@nixpkgs.nixlore.dev>
References: <198094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198094/commits/d04a430166ece80c5374b99e8619dad23a6535ed
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-tables/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-tables/default.nix

diff --git a/pkgs/development/python-modules/mdformat-tables/default.nix b/pkgs/development/python-modules/mdformat-tables/default.nix
new file mode 100644
index 000000000000..a3b7f5757b61
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-tables/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  flit-core,
+  markdown-it-py,
+  coverage,
+  mdformat,
+  pytest,
+  pytest-cov,
+}:
+buildPythonPackage rec {
+  pname = "mdformat-tables";
+  version = "0.4.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6.1";
+
+  src = fetchFromGitHub {
+    owner = "executablebooks";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Q61GmaRxjxJh9GjyR8QCZOH0njFUtAWihZ9lFQJ2nQQ=";
+  };
+
+  buildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    markdown-it-py
+    mdformat
+  ];
+
+  checkInputs = [
+    coverage
+    pytest
+    pytest-cov
+  ];
+
+  checkPhase = "pytest";
+
+  meta = with lib; {
+    description = "An mdformat plugin for rendering tables";
+    homepage = "https://github.com/executablebooks/mdformat-tables";
+    license = with licenses; [mit];
+    maintainers = with maintainers; [djacu];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac7aea67d2e7..529d9d53c7ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5700,6 +5700,8 @@ in {
 
   mdformat = callPackage ../development/python-modules/mdformat { };
 
+  mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
+
   mdit-py-plugins = callPackage ../development/python-modules/mdit-py-plugins { };
 
   mdurl = callPackage ../development/python-modules/mdurl { };
