From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.aiosql: init at 8.0
Date: Fri, 12 May 2023 22:37:35 +0000
Message-ID: <231546.patch.dff444070a26@nixpkgs.nixlore.dev>
In-Reply-To: <231546@nixpkgs.nixlore.dev>
References: <231546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231546/commits/dff444070a261ab199d8ff509ca671686f9d28da
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosql/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosql/default.nix

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
new file mode 100644
index 000000000000..88a1c7aa37ca
--- /dev/null
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pytestCheckHook
+, sphinxHook
+, sphinx-rtd-theme
+}:
+
+buildPythonPackage rec {
+  pname = "aiosql";
+  version = "8.0";
+  outputs = [ "out" "doc" ];
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "nackjicholson";
+    repo = "aiosql";
+    rev = "refs/tags/${version}";
+    hash = "sha256-cE89w1CbDqlkryRr3yAdSxAtWzV1+O+n41ihTwYWelE=";
+  };
+
+  sphinxRoot = "docs/source";
+
+  nativeBuildInputs = [
+    pytestCheckHook
+    sphinxHook
+    poetry-core
+    sphinx-rtd-theme
+  ];
+
+  pythonImportsCheck = [ "aiosql" ];
+
+  meta = with lib; {
+    description = "Simple SQL in Python";
+    homepage = "https://nackjicholson.github.io/aiosql/";
+    license = with licenses; [ bsd2 ];
+    maintainers = with maintainers; [ kaction ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ace7eaf4044e..73200f6904a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -328,6 +328,8 @@ self: super: with self; {
 
   aiosasl = callPackage ../development/python-modules/aiosasl { };
 
+  aiosql = callPackage ../development/python-modules/aiosql { };
+
   aiosenseme = callPackage ../development/python-modules/aiosenseme { };
 
   aiosenz = callPackage ../development/python-modules/aiosenz { };
