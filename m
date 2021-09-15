From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] emacsPackages:ott-mode: extract from manual-packages.nix
Date: Wed, 15 Sep 2021 02:02:44 +0000
Message-ID: <137944.patch.7ee513fddf88@nixpkgs.nixlore.dev>
In-Reply-To: <137944@nixpkgs.nixlore.dev>
References: <137944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137944/commits/7ee513fddf88e3e33eac96c2786f79943f38792c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  | 13 +------------
 .../emacs/elisp-packages/ott-mode/default.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/ott-mode/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 60754a4121f2..279ac72442b8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -224,18 +224,7 @@
 
   };
 
-  ott-mode = self.trivialBuild {
-    pname = "ott-mod";
-
-    inherit (pkgs.ott) src version;
-
-    postUnpack = "mv $sourceRoot/emacs/ott-mode.el $sourceRoot";
-
-    meta = {
-      description = "Standalone package providing ott-mode without building ott and with compiled bytecode.";
-      inherit (pkgs.haskellPackages.Agda.meta) homepage license;
-    };
-  };
+  ott-mode = callPackage ./ott-mode { };
 
   urweb-mode = callPackage ./urweb-mode { };
 
diff --git a/pkgs/applications/editors/emacs/elisp-packages/ott-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/ott-mode/default.nix
new file mode 100644
index 000000000000..6eeead468ff2
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/ott-mode/default.nix
@@ -0,0 +1,19 @@
+{ trivialBuild
+, ott
+, haskellPackages
+}:
+
+trivialBuild {
+  pname = "ott-mode";
+
+  inherit (ott) src version;
+
+  postUnpack = ''
+    mv $sourceRoot/emacs/ott-mode.el $sourceRoot
+  '';
+
+  meta = {
+    description = "Emacs ott mode (from ott sources)";
+    inherit (haskellPackages.Agda.meta) homepage license;
+  };
+}
