From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.androidtvremote2: init at 0.0.9
Date: Sun, 28 May 2023 19:27:21 +0000
Message-ID: <234674.patch.db00ba762570@nixpkgs.nixlore.dev>
In-Reply-To: <234674@nixpkgs.nixlore.dev>
References: <234674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234674/commits/db00ba762570b1f6cbfbb61e53d87460130bec71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../androidtvremote2/default.nix              | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/androidtvremote2/default.nix

diff --git a/pkgs/development/python-modules/androidtvremote2/default.nix b/pkgs/development/python-modules/androidtvremote2/default.nix
new file mode 100644
index 000000000000..62f124eb4d62
--- /dev/null
+++ b/pkgs/development/python-modules/androidtvremote2/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, aiofiles
+, buildPythonPackage
+, cryptography
+, fetchFromGitHub
+, protobuf
+, pythonOlder
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "androidtvremote2";
+  version = "0.0.9";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "tronikos";
+    repo = "androidtvremote2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gQ2PVEhX1jwd0yvMf/Z0yKvruDzpY5080x4IU2i/PJ4=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    aiofiles
+    cryptography
+    protobuf
+  ];
+
+  pythonImportsCheck = [
+    "androidtvremote2"
+  ];
+
+  # Module only has a dummy test
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Library to interact with the Android TV Remote protocol v2";
+    homepage = "https://github.com/tronikos/androidtvremote2";
+    changelog = "https://github.com/tronikos/androidtvremote2/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e663e10f2660..5c361e3a5740 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -468,6 +468,8 @@ self: super: with self; {
 
   androidtv = callPackage ../development/python-modules/androidtv { };
 
+  androidtvremote2 = callPackage ../development/python-modules/androidtvremote2 { };
+
   androguard = callPackage ../development/python-modules/androguard { };
 
   angr = callPackage ../development/python-modules/angr { };
