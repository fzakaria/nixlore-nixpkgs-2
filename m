From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] vscode-extensions.hashicorp.terraform: rename directory
Date: Sat, 18 Mar 2023 17:16:48 +0000
Message-ID: <221878.patch.ac9e2658cc99@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/ac9e2658cc99849b7a39efb696cc14dc78e92647
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../hashicorp.terraform/default.nix           | 20 +++++++++++++++++++
 .../fix-terraform-ls.patch                    | 19 ++++++++++++++++++
 .../vscode/extensions/terraform/default.nix   | 20 -------------------
 .../terraform/fix-terraform-ls.patch          | 19 ------------------
 5 files changed, 40 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/hashicorp.terraform/fix-terraform-ls.patch
 delete mode 100644 pkgs/applications/editors/vscode/extensions/terraform/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/terraform/fix-terraform-ls.patch

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 52b9f2dca6fc..fb89d5fd7b46 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1416,7 +1416,7 @@ let
         };
       };
 
-      hashicorp.terraform = callPackage ./terraform { };
+      hashicorp.terraform = callPackage ./hashicorp.terraform { };
 
       hookyqr.beautify = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
new file mode 100644
index 000000000000..e6e094bb1cb6
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/default.nix
@@ -0,0 +1,20 @@
+{ lib, vscode-utils, terraform-ls }:
+vscode-utils.buildVscodeMarketplaceExtension rec {
+  mktplcRef = {
+    name = "terraform";
+    publisher = "hashicorp";
+    version = "2.19.0";
+    sha256 = "sha256-k/fcEJuELz0xkwivSrP6Nxtz861BLq1wR2ZDMXVrvkY=";
+  };
+
+  patches = [ ./fix-terraform-ls.patch ];
+
+  postPatch = ''
+    substituteInPlace out/serverPath.js --replace TERRAFORM-LS-PATH ${terraform-ls}/bin/terraform-ls
+  '';
+
+  meta = with lib; {
+    license = licenses.mit;
+    maintainers = with maintainers; [ rhoriguchi ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/fix-terraform-ls.patch b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/fix-terraform-ls.patch
new file mode 100644
index 000000000000..e2dcd0b70aa9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/hashicorp.terraform/fix-terraform-ls.patch
@@ -0,0 +1,19 @@
+diff --git a/out/serverPath.js b/out/serverPath.js
+index fafa915..2e6d376 100644
+--- a/out/serverPath.js
++++ b/out/serverPath.js
+@@ -18,7 +18,13 @@ exports.CUSTOM_BIN_PATH_OPTION_NAME = 'languageServer.pathToBinary';
+ class ServerPath {
+     constructor(context) {
+         this.context = context;
+-        this.customBinPath = vscode.workspace.getConfiguration('terraform').get(exports.CUSTOM_BIN_PATH_OPTION_NAME);
++
++        const customBinPath = vscode.workspace.getConfiguration('terraform').get(exports.CUSTOM_BIN_PATH_OPTION_NAME);
++        if (!customBinPath) {
++          this.customBinPath = 'TERRAFORM-LS-PATH';
++        } else {
++            this.customBinPath = customBinPath;
++        }
+     }
+     installPath() {
+         return path.join(this.context.globalStorageUri.fsPath, INSTALL_FOLDER_NAME);
diff --git a/pkgs/applications/editors/vscode/extensions/terraform/default.nix b/pkgs/applications/editors/vscode/extensions/terraform/default.nix
deleted file mode 100644
index e6e094bb1cb6..000000000000
--- a/pkgs/applications/editors/vscode/extensions/terraform/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, vscode-utils, terraform-ls }:
-vscode-utils.buildVscodeMarketplaceExtension rec {
-  mktplcRef = {
-    name = "terraform";
-    publisher = "hashicorp";
-    version = "2.19.0";
-    sha256 = "sha256-k/fcEJuELz0xkwivSrP6Nxtz861BLq1wR2ZDMXVrvkY=";
-  };
-
-  patches = [ ./fix-terraform-ls.patch ];
-
-  postPatch = ''
-    substituteInPlace out/serverPath.js --replace TERRAFORM-LS-PATH ${terraform-ls}/bin/terraform-ls
-  '';
-
-  meta = with lib; {
-    license = licenses.mit;
-    maintainers = with maintainers; [ rhoriguchi ];
-  };
-}
diff --git a/pkgs/applications/editors/vscode/extensions/terraform/fix-terraform-ls.patch b/pkgs/applications/editors/vscode/extensions/terraform/fix-terraform-ls.patch
deleted file mode 100644
index e2dcd0b70aa9..000000000000
--- a/pkgs/applications/editors/vscode/extensions/terraform/fix-terraform-ls.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/out/serverPath.js b/out/serverPath.js
-index fafa915..2e6d376 100644
---- a/out/serverPath.js
-+++ b/out/serverPath.js
-@@ -18,7 +18,13 @@ exports.CUSTOM_BIN_PATH_OPTION_NAME = 'languageServer.pathToBinary';
- class ServerPath {
-     constructor(context) {
-         this.context = context;
--        this.customBinPath = vscode.workspace.getConfiguration('terraform').get(exports.CUSTOM_BIN_PATH_OPTION_NAME);
-+
-+        const customBinPath = vscode.workspace.getConfiguration('terraform').get(exports.CUSTOM_BIN_PATH_OPTION_NAME);
-+        if (!customBinPath) {
-+          this.customBinPath = 'TERRAFORM-LS-PATH';
-+        } else {
-+            this.customBinPath = customBinPath;
-+        }
-     }
-     installPath() {
-         return path.join(this.context.globalStorageUri.fsPath, INSTALL_FOLDER_NAME);
