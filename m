From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] vscode-extensions.WakaTime.vscode-wakatime: rename directory
Date: Sat, 18 Mar 2023 17:16:47 +0000
Message-ID: <221878.patch.499cce7ee98b@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/499cce7ee98bb42df910c6983434d4df1b9d149a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../WakaTime.vscode-wakatime/default.nix      | 22 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../vscode/extensions/wakatime/default.nix    | 22 -------------------
 3 files changed, 23 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/wakatime/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
new file mode 100644
index 000000000000..554b2bddb6ca
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, vscode-utils }:
+
+let
+  inherit (vscode-utils) buildVscodeMarketplaceExtension;
+in
+  buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-wakatime";
+      publisher = "WakaTime";
+      version = "18.0.5";
+      sha256 = "sha256-vWqGxMbxKqd4UgKK0sOKadMTDf6Y3TQxfWsc93MHjFs=";
+    };
+
+    meta = with lib; {
+      description = ''
+        Visual Studio Code plugin for automatic time tracking and metrics generated
+        from your programming activity
+      '';
+      license = licenses.bsd3;
+    };
+  }
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bbac7ed7672c..52b9f2dca6fc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3119,7 +3119,7 @@ let
         };
       };
 
-      WakaTime.vscode-wakatime = callPackage ./wakatime { };
+      WakaTime.vscode-wakatime = callPackage ./WakaTime.vscode-wakatime { };
 
       wingrunr21.vscode-ruby = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/wakatime/default.nix b/pkgs/applications/editors/vscode/extensions/wakatime/default.nix
deleted file mode 100644
index 554b2bddb6ca..000000000000
--- a/pkgs/applications/editors/vscode/extensions/wakatime/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib
-, vscode-utils }:
-
-let
-  inherit (vscode-utils) buildVscodeMarketplaceExtension;
-in
-  buildVscodeMarketplaceExtension {
-    mktplcRef = {
-      name = "vscode-wakatime";
-      publisher = "WakaTime";
-      version = "18.0.5";
-      sha256 = "sha256-vWqGxMbxKqd4UgKK0sOKadMTDf6Y3TQxfWsc93MHjFs=";
-    };
-
-    meta = with lib; {
-      description = ''
-        Visual Studio Code plugin for automatic time tracking and metrics generated
-        from your programming activity
-      '';
-      license = licenses.bsd3;
-    };
-  }
