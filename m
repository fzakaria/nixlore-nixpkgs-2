From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages:mdformat-frontmatter: init at 0.4.1
Date: Thu, 27 Oct 2022 17:49:23 +0000
Message-ID: <198098.patch.2a690356de21@nixpkgs.nixlore.dev>
In-Reply-To: <198098@nixpkgs.nixlore.dev>
References: <198098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198098/commits/2a690356de2152041e7774e87f4d7919a83b48e4
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mdformat-frontmatter/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-frontmatter/default.nix

diff --git a/pkgs/development/python-modules/mdformat-frontmatter/default.nix b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
new file mode 100644
index 000000000000..caf33aee3e7d
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  flit-core,
+  mdformat,
+  mdit-py-plugins,
+  ruamel-yaml,
+  coverage,
+  pytest,
+  pytest-cov,
+}:
+buildPythonPackage rec {
+  pname = "mdformat-frontmatter";
+  version = "0.4.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "butler54";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-gaaWPwtnlSPUv8ai2RJsAcwxCZaHtqPlkjAlauQrr78=";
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
+  checkInputs = [
+    coverage
+    pytest
+    pytest-cov
+  ];
+
+  checkPhase = "pytest";
+
+  meta = with lib; {
+    description = "An mdformat plugin for ensuring that yaml front-matter is respected";
+    homepage = "https://github.com/butler54/mdformat-frontmatter";
+    license = with licenses; [mit];
+    maintainers = with maintainers; [djacu];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04c9ec2047cb..a023f86a2a62 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5567,6 +5567,8 @@ self: super: with self; {
 
   mdformat = callPackage ../development/python-modules/mdformat { };
 
+  mdformat-frontmatter = callPackage ../development/python-modules/mdformat-frontmatter { };
+
   mdit-py-plugins = callPackage ../development/python-modules/mdit-py-plugins { };
 
   mdurl = callPackage ../development/python-modules/mdurl { };
