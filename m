From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] emacs.pkgs.prisma-mode: move to a dedicated directory
Date: Sun, 13 Nov 2022 01:32:46 +0000
Message-ID: <200961.patch.c47cbf3acaff@nixpkgs.nixlore.dev>
In-Reply-To: <200961@nixpkgs.nixlore.dev>
References: <200961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200961/commits/c47cbf3acaff10179b418c216bb5e6e1cd63c2c4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no tangible reason to pollute a file like manual-packages with full
descriptions of expressions. `callPackage` exists for a reason :)
---
 .../emacs/elisp-packages/manual-packages.nix  | 29 +---------------
 .../elisp-packages/prisma-mode/default.nix    | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/prisma-mode/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index fc7d9a8f7cd5..4af76153af86 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -10,34 +10,7 @@ self: with self; {
 
   matrix-client = callPackage ./matrix-client { _map = self.map; };
 
-  prisma-mode = let
-    rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
-  in melpaBuild {
-    pname = "prisma-mode";
-    version = "20211207.0";
-
-    commit = rev;
-
-    packageRequires = [ js2-mode ];
-
-    src = pkgs.fetchFromGitHub {
-      owner = "pimeys";
-      repo = "emacs-prisma-mode";
-      inherit rev;
-      sha256 = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
-    };
-
-    recipe = pkgs.writeText "recipe" ''
-      (prisma-mode
-      :repo "pimeys/emacs-prisma-mode"
-      :fetcher github)
-    '';
-
-    meta = {
-      description = "Major mode for Prisma Schema Language";
-      license = lib.licenses.gpl2Only;
-    };
-  };
+  prisma-mode = callPackage ./prisma-mode { };
 
   agda-input = callPackage ./agda-input { };
 
diff --git a/pkgs/applications/editors/emacs/elisp-packages/prisma-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/prisma-mode/default.nix
new file mode 100644
index 000000000000..983363ae838f
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/prisma-mode/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchFromGitHub
+, melpaBuild
+, js2-mode
+, writeText
+}:
+
+let
+  rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
+in melpaBuild {
+  pname = "prisma-mode";
+  version = "20211207.0";
+
+  commit = rev;
+
+  packageRequires = [ js2-mode ];
+
+  src = fetchFromGitHub {
+    owner = "pimeys";
+    repo = "emacs-prisma-mode";
+    inherit rev;
+    sha256 = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
+  };
+
+  recipe = writeText "recipe" ''
+    (prisma-mode :repo "pimeys/emacs-prisma-mode" :fetcher github)
+  '';
+
+  meta = {
+    description = "Major mode for Prisma Schema Language";
+    license = lib.licenses.gpl2Only;
+  };
+}
