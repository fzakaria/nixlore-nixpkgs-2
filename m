From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vue.volar: init at 1.8.8
Date: Sun, 03 Sep 2023 13:19:32 +0000
Message-ID: <253125.patch.4cf9bca5c32c@nixpkgs.nixlore.dev>
In-Reply-To: <253125@nixpkgs.nixlore.dev>
References: <253125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253125/commits/4cf9bca5c32c6b7ab177070397af5cb5b392bf9e
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..efdb6d2c74829 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3725,6 +3725,20 @@ let
         };
       };
 
+      Vue.volar = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "volar";
+          publisher = "Vue";
+          version = "1.8.8";
+          sha256 = "sha256-+lNyotrDzJDFfut+XCSIzAgLs+M6Y1uXN8iLRpue6ag=";
+        };
+        meta = {
+          description = "Language support for Vue 3";
+          homepage = "https://github.com/vuejs/language-tools";
+          license = lib.licenses.mit;
+        };
+      };
+
       waderyan.gitblame = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "gitblame";
@@ -3921,6 +3935,7 @@ let
     ms-vscode.PowerShell = super.ms-vscode.powershell;
     rioj7.commandOnAllFiles = super.rioj7.commandonallfiles;
     WakaTime.vscode-wakatime = super.wakatime.vscode-wakatime;
+    vue.volar = super.Vue.volar;
   };
 
   # TODO: add overrides overlay, so that we can have a generated.nix
