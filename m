From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] gitls: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:30 +0000
Message-ID: <204038.patch.b8cee5241361@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/b8cee524136183bc57e45ffe07abac7c6189fb58
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/gitls/default.nix           | 34 +++++++++++++++++++
 pkgs/tools/security/gitls/default.nix         | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 35 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/gitls/default.nix
 delete mode 100644 pkgs/tools/security/gitls/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/gitls/default.nix b/pkgs/applications/version-management/git-and-tools/gitls/default.nix
new file mode 100644
index 000000000000..4cda10b38057
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/gitls/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, gitls
+, fetchFromGitHub
+, testers
+}:
+
+buildGoModule rec {
+  pname = "gitls";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "hahwul";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-kLkH/nNidd1QNPKvo7fxZwMhTgd4AVB8Ofw0Wo0z6c0=";
+  };
+
+  vendorSha256 = null;
+
+  passthru.tests.version = testers.testVersion {
+    package = gitls;
+    command = "gitls -version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Tools to enumerate git repository URL";
+    homepage = "https://github.com/hahwul/gitls";
+    changelog = "https://github.com/hahwul/gitls/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/tools/security/gitls/default.nix b/pkgs/tools/security/gitls/default.nix
deleted file mode 100644
index 4cda10b38057..000000000000
--- a/pkgs/tools/security/gitls/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildGoModule
-, gitls
-, fetchFromGitHub
-, testers
-}:
-
-buildGoModule rec {
-  pname = "gitls";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "hahwul";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-kLkH/nNidd1QNPKvo7fxZwMhTgd4AVB8Ofw0Wo0z6c0=";
-  };
-
-  vendorSha256 = null;
-
-  passthru.tests.version = testers.testVersion {
-    package = gitls;
-    command = "gitls -version";
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "Tools to enumerate git repository URL";
-    homepage = "https://github.com/hahwul/gitls";
-    changelog = "https://github.com/hahwul/gitls/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e793f37bfb31..37084d51e4c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1825,7 +1825,7 @@ with pkgs;
 
   gitlint = python3Packages.callPackage ../applications/version-management/git-and-tools/gitlint { };
 
-  gitls = callPackage ../tools/security/gitls { };
+  gitls = callPackage ../applications/version-management/git-and-tools/gitls { };
 
   gitnuro = callPackage ../applications/version-management/git-and-tools/gitnuro { };
 
