From: "Brian Ryall" <brian@brianryall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mdformat-gfg:init at v0.3.5
Date: Tue, 30 May 2023 02:58:54 +0000
Message-ID: <234916.patch.d35388d349d8@nixpkgs.nixlore.dev>
In-Reply-To: <234916@nixpkgs.nixlore.dev>
References: <234916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234916/commits/d35388d349d89aaafdcbb6645a182817eec3118a
X-GitHub-Login: polarmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdformat-gfm/default.nix   | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-gfm/default.nix

diff --git a/pkgs/development/python-modules/mdformat-gfm/default.nix b/pkgs/development/python-modules/mdformat-gfm/default.nix
new file mode 100644
index 000000000000..fb10375572f0
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-gfm/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, poetry-core
+, linkify-it-py
+, markdown-it-py
+, mdformat
+, mdformat-tables
+, mdit-py-plugins
+, pytestCheckHook
+,
+}:
+buildPythonPackage rec {
+  pname = "mdformat-gfm";
+  version = "0.3.5";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "hukkin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-7sIa50jCN+M36Y0C05QaAL+TVwLzKxJ0gzpZI1YQFxg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "linkify" "linkify-it-py"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    linkify-it-py
+    markdown-it-py
+    mdformat
+    mdformat-tables
+    mdit-py-plugins
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "An mdformat plugin for GitHub Flavored Markdown compatibility";
+    homepage = "https://github.com/hukkin/mdformat-gfm";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ polarmutex ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd4a58c1891d..ae945165e6e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6106,6 +6106,8 @@ self: super: with self; {
 
   mdformat = callPackage ../development/python-modules/mdformat { };
 
+  mdformat-gfm = callPackage ../development/python-modules/mdformat-gfm { };
+
   mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
 
   mdit-py-plugins = callPackage ../development/python-modules/mdit-py-plugins { };
