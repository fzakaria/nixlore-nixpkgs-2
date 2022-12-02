From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] git-fire: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:15 +0000
Message-ID: <204038.patch.7601b8d8f5b8@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/7601b8d8f5b8df5c2fa33c521564a697a45f88d4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-fire/default.nix        | 31 +++++++++++++++++++
 pkgs/tools/misc/git-fire/default.nix          | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-fire/default.nix
 delete mode 100644 pkgs/tools/misc/git-fire/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-fire/default.nix b/pkgs/applications/version-management/git-and-tools/git-fire/default.nix
new file mode 100644
index 000000000000..bc7e9f4840b7
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-fire/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "git-fire";
+  version = "unstable-2017-08-27";
+
+  src = fetchFromGitHub {
+    owner = "qw3rtman";
+    repo = "git-fire";
+    rev = "d72b68ed356f726c77c60294f9220275f16c9931";
+    sha256 = "1hdwkhyjjx31y0lpjkhbb4f5y9f7g70fnd4c2246cmk2rbsvj5b2";
+  };
+
+  installPhase = ''
+    install -D -m755 $src/git-fire $out/bin/git-fire
+  '';
+
+  meta = with lib; {
+    description = ''
+      Push ALL changes in a git repository
+    '';
+    longDescription = ''
+      In the event of an emergency (fire, etc.), automatically commit all changes/files in a repository, pushing to all known remotes all commits and stashes.
+    '';
+    homepage = "https://github.com/qw3rtman/git-fire";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ swflint ];
+    mainProgram = "git-fire";
+  };
+}
diff --git a/pkgs/tools/misc/git-fire/default.nix b/pkgs/tools/misc/git-fire/default.nix
deleted file mode 100644
index bc7e9f4840b7..000000000000
--- a/pkgs/tools/misc/git-fire/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "git-fire";
-  version = "unstable-2017-08-27";
-
-  src = fetchFromGitHub {
-    owner = "qw3rtman";
-    repo = "git-fire";
-    rev = "d72b68ed356f726c77c60294f9220275f16c9931";
-    sha256 = "1hdwkhyjjx31y0lpjkhbb4f5y9f7g70fnd4c2246cmk2rbsvj5b2";
-  };
-
-  installPhase = ''
-    install -D -m755 $src/git-fire $out/bin/git-fire
-  '';
-
-  meta = with lib; {
-    description = ''
-      Push ALL changes in a git repository
-    '';
-    longDescription = ''
-      In the event of an emergency (fire, etc.), automatically commit all changes/files in a repository, pushing to all known remotes all commits and stashes.
-    '';
-    homepage = "https://github.com/qw3rtman/git-fire";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ swflint ];
-    mainProgram = "git-fire";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22520c82df5c..ac6cde79b59d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1698,7 +1698,7 @@ with pkgs;
 
   git-fast-export = callPackage ../applications/version-management/git-and-tools/fast-export { };
 
-  git-fire = callPackage ../tools/misc/git-fire { };
+  git-fire = callPackage ../applications/version-management/git-and-tools/git-fire { };
 
   git-ftp = callPackage ../development/tools/git-ftp { };
 
