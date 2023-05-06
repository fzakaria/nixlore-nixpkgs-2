From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.abstract-singleton: init at 1.0.1
Date: Sat, 06 May 2023 17:22:32 +0000
Message-ID: <230370.patch.d2d8f408c867@nixpkgs.nixlore.dev>
In-Reply-To: <230370@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370/commits/d2d8f408c867c4e6520769262698127c49fa7191
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../abstract-singleton/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/abstract-singleton/default.nix

diff --git a/pkgs/development/python-modules/abstract-singleton/default.nix b/pkgs/development/python-modules/abstract-singleton/default.nix
new file mode 100644
index 000000000000..e72006bf6685
--- /dev/null
+++ b/pkgs/development/python-modules/abstract-singleton/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "abstract-singleton";
+  version = "1.0.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "abstract_singleton";
+    hash = "sha256-2X0m7Ly3Qi943xsLykigPfW6BM9YhExtoDOnhAvqroI=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "abstract_singleton"
+  ];
+
+  meta = {
+    changelog = "https://github.com/BillSchumacher/Abstract-Singleton/releases/tag/${version}";
+    homepage = "https://github.com/BillSchumacher/Abstract-Singleton";
+    description = "A Singleton that also enforces abstract methods are implemented";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a6d936c7b4f..fe6a7cd6e308 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20,6 +20,8 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  abstract-singleton = callPackage ../development/python-modules/abstract-singleton { };
+
   accessible-pygments = callPackage ../development/python-modules/accessible-pygments { };
 
   accelerate = callPackage ../development/python-modules/accelerate { };
