From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] git-crecord: move to git-and-tools
Date: Sun, 04 Dec 2022 12:52:58 +0000
Message-ID: <204472.patch.5b9181d62531@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472/commits/5b9181d62531c34164c6c913848c48c7a384a724
X-GitHub-Login: rapenne-s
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
 
