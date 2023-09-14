From: "Sreekara Chelamalla" <sreec@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bigeye-cli-python: init at 0.3.42
Date: Thu, 14 Sep 2023 00:31:51 +0000
Message-ID: <255043.patch.c01b74d7c36e@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043/commits/c01b74d7c36e6fbb21b739e90a79becabe7f58af
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/bigeye-cli/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/admin/bigeye-cli/default.nix

diff --git a/pkgs/tools/admin/bigeye-cli/default.nix b/pkgs/tools/admin/bigeye-cli/default.nix
new file mode 100644
index 000000000000..a6bfc5dee71a
--- /dev/null
+++ b/pkgs/tools/admin/bigeye-cli/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, python3
+, fetchPypi
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "bigeye_cli";
+  version = "0.3.42";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-NcSOnsEvyrqGmoFXiqdLCPoC62/Hwd2waiWtMwevUqY=";
+  };
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/bigeye-cli/";
+    description = "Bigeye CLI offers developer tools for maintaining your developer workspace.";
+    mainProgram = "bigeye";
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea85342a633d..ba130eca258c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15541,6 +15541,8 @@ with pkgs;
 
   bfc = callPackage ../development/compilers/bfc { };
 
+  bigeye-cli = python3Packages.callPackage ../tools/admin/bigeye-cli { };
+
   bigloo = callPackage ../development/compilers/bigloo { };
 
   binaryen = callPackage ../development/compilers/binaryen {
