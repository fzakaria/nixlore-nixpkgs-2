From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] git-quick-stats: move to git-and-tools
Date: Fri, 02 Dec 2022 02:32:20 +0000
Message-ID: <204038.patch.c2cb7d6ef64f@nixpkgs.nixlore.dev>
In-Reply-To: <204038@nixpkgs.nixlore.dev>
References: <204038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204038/commits/c2cb7d6ef64f9a7db688a397e2890bacb99099c1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-quick-stats/default.nix | 51 +++++++++++++++++++
 .../tools/git-quick-stats/default.nix         | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 52 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
 delete mode 100644 pkgs/development/tools/git-quick-stats/default.nix

diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
new file mode 100644
index 000000000000..336c24819baf
--- /dev/null
+++ b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv
+, fetchFromGitHub
+, makeWrapper
+, coreutils
+, gawk
+, git
+, gnugrep
+, ncurses
+, util-linux
+}:
+
+stdenv.mkDerivation rec {
+  pname = "git-quick-stats";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    repo = "git-quick-stats";
+    owner = "arzzen";
+    rev = version;
+    sha256 = "sha256-QmHb5MWZpbZjc93XgdPFabgzT7S522ZN27p6tdL46Y0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installFlags = [
+    "PREFIX=${builtins.placeholder "out"}"
+  ];
+
+  postInstall =
+    let
+      path = lib.makeBinPath [
+        coreutils
+        gawk
+        git
+        gnugrep
+        ncurses
+        util-linux
+      ];
+    in
+    ''
+      wrapProgram $out/bin/git-quick-stats --suffix PATH : ${path}
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/arzzen/git-quick-stats";
+    description = "A simple and efficient way to access various statistics in git repository";
+    platforms = platforms.all;
+    maintainers = [ maintainers.kmein ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/tools/git-quick-stats/default.nix b/pkgs/development/tools/git-quick-stats/default.nix
deleted file mode 100644
index 336c24819baf..000000000000
--- a/pkgs/development/tools/git-quick-stats/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, makeWrapper
-, coreutils
-, gawk
-, git
-, gnugrep
-, ncurses
-, util-linux
-}:
-
-stdenv.mkDerivation rec {
-  pname = "git-quick-stats";
-  version = "2.4.0";
-
-  src = fetchFromGitHub {
-    repo = "git-quick-stats";
-    owner = "arzzen";
-    rev = version;
-    sha256 = "sha256-QmHb5MWZpbZjc93XgdPFabgzT7S522ZN27p6tdL46Y0=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installFlags = [
-    "PREFIX=${builtins.placeholder "out"}"
-  ];
-
-  postInstall =
-    let
-      path = lib.makeBinPath [
-        coreutils
-        gawk
-        git
-        gnugrep
-        ncurses
-        util-linux
-      ];
-    in
-    ''
-      wrapProgram $out/bin/git-quick-stats --suffix PATH : ${path}
-    '';
-
-  meta = with lib; {
-    homepage = "https://github.com/arzzen/git-quick-stats";
-    description = "A simple and efficient way to access various statistics in git repository";
-    platforms = platforms.all;
-    maintainers = [ maintainers.kmein ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c99bf476732..9cd9535bc54e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1736,7 +1736,7 @@ with pkgs;
 
   git-publish = python3Packages.callPackage ../applications/version-management/git-and-tools/git-publish { };
 
-  git-quick-stats = callPackage ../development/tools/git-quick-stats { };
+  git-quick-stats = callPackage ../applications/version-management/git-and-tools/git-quick-stats { };
 
   git-quickfix = callPackage ../applications/version-management/git-and-tools/git-quickfix {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
