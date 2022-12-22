From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.shlib: init at 1.5
Date: Thu, 22 Dec 2022 01:06:13 +0000
Message-ID: <207188.patch.defb6bb79809@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/defb6bb79809c021f9070677e2689efb45a463bf
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shlib/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/shlib/default.nix

diff --git a/pkgs/development/python-modules/shlib/default.nix b/pkgs/development/python-modules/shlib/default.nix
new file mode 100644
index 000000000000..73f963c79e4c
--- /dev/null
+++ b/pkgs/development/python-modules/shlib/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, braceexpand
+, inform
+}:
+
+buildPythonPackage rec {
+  pname = "shlib";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "KenKundert";
+    repo = "shlib";
+    rev = "v${version}";
+    sha256 = "sha256-2fwRxa64QXKJuhYwt9Z4BxhTeq1iwbd/IznfxPUjeSM=";
+  };
+
+  pythonImportsCheck = [ "shlib" ];
+  postPatch = ''
+    patchShebangs .
+  '';
+  checkInputs = [
+    pytestCheckHook
+  ];
+  propagatedBuildInputs = [
+    braceexpand
+    inform
+  ];
+
+  meta = with lib; {
+    description = "shell library";
+    homepage = "https://github.com/KenKundert/shlib";
+    changelog = "https://github.com/KenKundert/shlib/releases/tag/v${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a2453e8205..863de73235ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10274,6 +10274,8 @@ self: super: with self; {
 
   sh = callPackage ../development/python-modules/sh { };
 
+  shlib = callPackage ../development/python-modules/shlib { };
+
   shellescape = callPackage ../development/python-modules/shellescape { };
 
   shellingham = callPackage ../development/python-modules/shellingham { };
