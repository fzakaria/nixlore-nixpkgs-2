From: "Brian Ryall" <brian@brianryall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mdformat-frontmatter:init at v2.0.1
Date: Tue, 30 May 2023 02:58:55 +0000
Message-ID: <234916.patch.78039054bdb4@nixpkgs.nixlore.dev>
In-Reply-To: <234916@nixpkgs.nixlore.dev>
References: <234916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234916/commits/78039054bdb4507adfe25bcbce0ba59385c77c26
X-GitHub-Login: polarmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-frontmatter/default.nix          | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-frontmatter/default.nix

diff --git a/pkgs/development/python-modules/mdformat-frontmatter/default.nix b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
new file mode 100644
index 000000000000..afbb23722ef4
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, flit-core
+, pytestCheckHook
+, mdformat
+, mdit-py-plugins
+, ruamel-yaml
+,
+}:
+buildPythonPackage rec {
+  pname = "mdformat-frontmatter";
+  version = "2.0.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "butler54";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-PhT5whtvvcYSs5gHQEsIvV1evhx7jR+3DWFMHrF0uMw=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    mdformat
+    mdit-py-plugins
+    ruamel-yaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "mdformat_frontmatter"
+  ];
+
+  meta = with lib; {
+    description = "An mdformat plugin for rendering tables";
+    homepage = "https://github.com/executablebooks/mdformat-tables";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ polarmutex ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae945165e6e6..2565f219173b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6106,6 +6106,8 @@ self: super: with self; {
 
   mdformat = callPackage ../development/python-modules/mdformat { };
 
+  mdformat-frontmatter = callPackage ../development/python-modules/mdformat-frontmatter { };
+
   mdformat-gfm = callPackage ../development/python-modules/mdformat-gfm { };
 
   mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
