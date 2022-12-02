From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] git-crecord: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:14 +0000
Message-ID: <204038.patch.f4c3e8fa5a76@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/f4c3e8fa5a7632726632fd3242e7403360e66fc0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-crecord/default.nix     | 25 +++++++++++++++++++
 .../git-crecord/default.nix                   | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-crecord/default.nix
 delete mode 100644 pkgs/applications/version-management/git-crecord/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-crecord/default.nix b/pkgs/applications/version-management/git-and-tools/git-crecord/default.nix
new file mode 100644
index 000000000000..1ad75e75b7bf
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-crecord/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "git-crecord";
+  version = "20220324.0";
+
+  src = fetchFromGitHub {
+    owner = "andrewshadura";
+    repo = "git-crecord";
+    rev = version;
+    sha256 = "sha256-LWO9vteTIe54zTDWyRotLKIIi5SaGD0c9s7B5aBHm0s=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ docutils ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/andrewshadura/git-crecord";
+    description = "Git subcommand to interactively select changes to commit or stage";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/applications/version-management/git-crecord/default.nix b/pkgs/applications/version-management/git-crecord/default.nix
deleted file mode 100644
index 1ad75e75b7bf..000000000000
--- a/pkgs/applications/version-management/git-crecord/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchFromGitHub, python3 }:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "git-crecord";
-  version = "20220324.0";
-
-  src = fetchFromGitHub {
-    owner = "andrewshadura";
-    repo = "git-crecord";
-    rev = version;
-    sha256 = "sha256-LWO9vteTIe54zTDWyRotLKIIi5SaGD0c9s7B5aBHm0s=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [ docutils ];
-
-  # has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/andrewshadura/git-crecord";
-    description = "Git subcommand to interactively select changes to commit or stage";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4220a1d1dd3..22520c82df5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1680,7 +1680,7 @@ with pkgs;
 
   git-cola = callPackage ../applications/version-management/git-and-tools/git-cola { };
 
-  git-crecord = callPackage ../applications/version-management/git-crecord { };
+  git-crecord = callPackage ../applications/version-management/git-and-tools/git-crecord { };
 
   git-credential-1password = callPackage ../applications/version-management/git-and-tools/git-credential-1password { };
 
