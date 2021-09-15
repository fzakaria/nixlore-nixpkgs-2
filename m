From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] emacsPackages.agda-input: extract from manual-packages.nix
Date: Wed, 15 Sep 2021 02:02:46 +0000
Message-ID: <137944.patch.a3c0347b9443@nixpkgs.nixlore.dev>
In-Reply-To: <137944@nixpkgs.nixlore.dev>
References: <137944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137944/commits/a3c0347b944342995677f46b6c5dc0c02c21e3ac
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/agda-input/default.nix      | 18 ++++++++++++++++++
 .../emacs/elisp-packages/manual-packages.nix   | 13 +------------
 2 files changed, 19 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix b/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix
new file mode 100644
index 000000000000..e2a9944e83bf
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix
@@ -0,0 +1,18 @@
+{ trivialBuild
+, haskellPackages
+}
+
+trivialBuild {
+  pname = "agda-input";
+
+  inherit (haskellPackages.Agda) src version;
+
+  postUnpack = ''
+    mv $sourceRoot/src/data/emacs-mode/agda-input.el $sourceRoot
+  '';
+
+  meta = {
+    inherit (haskellPackages.Agda.meta) homepage license;
+    description = "Standalone package providing the agda-input method without building Agda.";
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 314bad6fcdb8..7e5fda8e61be 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -150,18 +150,7 @@
 
   agda2-mode = callPackage ./agda2-mode { };
 
-  agda-input = self.trivialBuild {
-    pname = "agda-input";
-
-    inherit (pkgs.haskellPackages.Agda) src version;
-
-    postUnpack = "mv $sourceRoot/src/data/emacs-mode/agda-input.el $sourceRoot";
-
-    meta = {
-      description = "Standalone package providing the agda-input method without building Agda.";
-      inherit (pkgs.haskellPackages.Agda.meta) homepage license;
-    };
-  };
+  agda-input = callPackage ./agda-input{ };
 
   # may be part of MELPA in the future, see
   # https://github.com/mlochbaum/BQN/issues/10#issuecomment-912982874
