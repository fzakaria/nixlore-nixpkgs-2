From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.plux: init at 1.3.1
Date: Wed, 24 Aug 2022 05:06:01 +0000
Message-ID: <188118.patch.adb60377e35e@nixpkgs.nixlore.dev>
In-Reply-To: <188118@nixpkgs.nixlore.dev>
References: <188118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188118/commits/adb60377e35efcc13cbafe070a9b1578c97fa858
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plux/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/plux/default.nix

diff --git a/pkgs/development/python-modules/plux/default.nix b/pkgs/development/python-modules/plux/default.nix
new file mode 100644
index 000000000000..70ba8d6b28f0
--- /dev/null
+++ b/pkgs/development/python-modules/plux/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, stevedore
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "plux";
+  version = "1.3.1";
+  format = "pyproject";
+
+  # Tests are not available from PyPi
+  src = fetchFromGitHub {
+    owner = "localstack";
+    repo = "plux";
+    # Request for proper tags: https://github.com/localstack/plux/issues/4
+    rev = "a412ab0a0d7d17c3b5e1f560b7b31dc1876598f7";
+    sha256 = "sha256-zFwrRc93R4cXah7zYXjVLBIeBpDedsInxuyXOyBI8SA=";
+  };
+
+  propagatedBuildInputs = [
+    stevedore
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "plugin.core" ];
+
+  meta = with lib; {
+    description = "Dynamic code loading framework for building pluggable Python distributions";
+    homepage = "https://github.com/localstack/plux";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aeef12baa1f3..2b8c171eef81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6986,6 +6986,8 @@ in {
 
   plumbum = callPackage ../development/python-modules/plumbum { };
 
+  plux = callPackage ../development/python-modules/plux { };
+
   ply = callPackage ../development/python-modules/ply { };
 
   plyer = callPackage ../development/python-modules/plyer { };
