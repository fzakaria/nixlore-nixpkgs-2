From: "Aidan Gauland" <aidalgol+git@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] header-file-mode: init at version unstable-2022-04-19
Date: Tue, 19 Apr 2022 02:19:26 +0000
Message-ID: <169263.patch.64240018e045@nixpkgs.nixlore.dev>
In-Reply-To: <169263@nixpkgs.nixlore.dev>
References: <169263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169263/commits/64240018e04560c49288daf043f113d5c0b67829
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Emacs library `header-file' from GitHub.
---
 maintainers/maintainer-list.nix               |  6 ++++
 .../header-file-mode/default.nix              | 30 +++++++++++++++++++
 .../emacs/elisp-packages/manual-packages.nix  |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 287a20b2f048..5fd6a729c829 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -380,6 +380,12 @@
     githubId = 209175;
     name = "Alesya Huzik";
   };
+  aidalgol = {
+    email = "aidalgol+nixpkgs@fastmail.net";
+    github = "aidalgol";
+    githubId = 2313201;
+    name = "Aidan Gauland";
+  };
   aij = {
     email = "aij+git@mrph.org";
     github = "aij";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
new file mode 100644
index 000000000000..7fd3280d807f
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
@@ -0,0 +1,30 @@
+{ trivialBuild
+, lib
+, fetchFromGitHub
+}:
+
+trivialBuild {
+  pname = "header-file-mode";
+  version = "unstable-2022-04-19";
+
+  src = fetchFromGitHub {
+    owner = "0x4b";
+    repo = "header-file-mode";
+    rev = "fdf1930730e1b0c3f82490099a1325805491eff5";
+    sha256 = "sha256-FJgRI6RLQk9osh7d+YRfrV5CoGCDx2cZvsjAWlm969c=";
+  };
+
+  postUnpack = ''
+    sourceRoot="$sourceRoot/lisp"
+  '';
+
+  meta = {
+    description = ''
+      A major mode that, when associated with the .h file extension, will put
+      those file into the major mode of their corresponding implementation file.
+    '';
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with maintainers; [ aidalgol ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index f289d3d82efc..56a3b696852d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -178,6 +178,8 @@
 
   git-undo = callPackage ./git-undo { };
 
+  header-file-mode = callPackage ./header-file-mode { };
+
   helm-words = callPackage ./helm-words { };
 
   isearch-plus = callPackage ./isearch-plus { };
