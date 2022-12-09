From: "Mihai Fufezan" <fufexan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.catppuccin: init at 1.1.1
Date: Fri, 09 Dec 2022 20:02:17 +0000
Message-ID: <205364.patch.64c7c5df40f8@nixpkgs.nixlore.dev>
In-Reply-To: <205364@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364/commits/64c7c5df40f85279cb9f50d0f4b465fb719a97e9
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catppuccin/default.nix     | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/catppuccin/default.nix

diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
new file mode 100644
index 000000000000..5a53233fff87
--- /dev/null
+++ b/pkgs/development/python-modules/catppuccin/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+, pygments
+}:
+
+buildPythonPackage rec {
+  pname = "catppuccin";
+  version = "1.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mHNuV3yIuFL2cixDOr+//+/b9iD2fN82cfLzZkegxKc=";
+  };
+
+  propagatedBuildInputs = [ pygments ];
+
+  pythonImportsCheck = [ "catppuccin" ];
+
+  meta = with lib; {
+    description = "Soothing pastel theme for Python";
+    homepage = "https://github.com/catppuccin/python";
+    maintainers = with maintainers; [ fufexan ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b9ac35ef5fb..d2fccbcbabff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1550,6 +1550,8 @@ self: super: with self; {
 
   catboost = callPackage ../development/python-modules/catboost { };
 
+  catppuccin = callPackage ../development/python-modules/catppuccin { };
+
   cattrs = callPackage ../development/python-modules/cattrs { };
 
   cbeams = callPackage ../misc/cbeams { };
