From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.blockfrost-python: init at 0.5.3
Date: Thu, 31 Aug 2023 03:06:04 +0000
Message-ID: <252483.patch.0042d1a59957@nixpkgs.nixlore.dev>
In-Reply-To: <252483@nixpkgs.nixlore.dev>
References: <252483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252483/commits/0042d1a5995776402522377de809613aa1b3fe04
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockfrost-python/default.nix             | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/blockfrost-python/default.nix

diff --git a/pkgs/development/python-modules/blockfrost-python/default.nix b/pkgs/development/python-modules/blockfrost-python/default.nix
new file mode 100644
index 0000000000000..043384e80bf0e
--- /dev/null
+++ b/pkgs/development/python-modules/blockfrost-python/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+# Python deps
+, requests
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "blockfrost-python";
+  version = "0.5.3";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "blockfrost";
+    repo = "blockfrost-python";
+    rev = "${version}";
+    hash = "sha256-mQ8avjyLARJONYn18neCyuHEuv3ySyCNMe+P4+Dlxck=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "blockfrost" ];
+
+  meta = with lib; {
+    description = "Python SDK for the Blockfrost.io API";
+    homepage = "https://github.com/blockfrost/blockfrost-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07579855b6645..2403280c6814c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1436,6 +1436,8 @@ self: super: with self; {
 
   block-io = callPackage ../development/python-modules/block-io { };
 
+  blockfrost-python = callPackage ../development/python-modules/blockfrost-python { };
+
   blocksat-cli = callPackage ../development/python-modules/blocksat-cli { };
 
   blosc2 = callPackage ../development/python-modules/blosc2 { };
