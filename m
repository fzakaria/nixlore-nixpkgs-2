From: "Vanilla" <neko@hydev.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.formulahendry.terminal: init at 0.0.10
Date: Sat, 18 Sep 2021 00:04:08 +0000
Message-ID: <138344.patch.83b8e20d8f76@nixpkgs.nixlore.dev>
In-Reply-To: <138344@nixpkgs.nixlore.dev>
References: <138344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138344/commits/83b8e20d8f76b51d7788f10dba0a31383e77ec36
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 70 +++++++++++++++----------
 1 file changed, 42 insertions(+), 28 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 92c530432a89..fa871bd0cd41 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -646,39 +646,53 @@ let
         };
       };
 
-      formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "auto-close-tag";
-          publisher = "formulahendry";
-          version = "0.5.6";
-          sha256 = "058jgmllqb0j6gg5anghdp35nkykii28igfcwqgh4bp10pyvspg0";
-        };
-        meta = {
-          license = lib.licenses.mit;
+      formulahendry = {
+        auto-close-tag = buildVscodeMarketplaceExtension {
+          mktplcRef = {
+            name = "auto-close-tag";
+            publisher = "formulahendry";
+            version = "0.5.6";
+            sha256 = "058jgmllqb0j6gg5anghdp35nkykii28igfcwqgh4bp10pyvspg0";
+          };
+          meta = {
+            license = lib.licenses.mit;
+          };
         };
-      };
 
-      formulahendry.auto-rename-tag = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "auto-rename-tag";
-          publisher = "formulahendry";
-          version = "0.1.6";
-          sha256 = "0cqg9mxkyf41brjq2c764w42lzyn6ffphw6ciw7xnqk1h1x8wwbs";
-        };
-        meta = {
-          license = lib.licenses.mit;
+        auto-rename-tag = buildVscodeMarketplaceExtension {
+          mktplcRef = {
+            name = "auto-rename-tag";
+            publisher = "formulahendry";
+            version = "0.1.6";
+            sha256 = "0cqg9mxkyf41brjq2c764w42lzyn6ffphw6ciw7xnqk1h1x8wwbs";
+          };
+          meta = {
+            license = lib.licenses.mit;
+          };
         };
-      };
 
-      formulahendry.code-runner = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "code-runner";
-          publisher = "formulahendry";
-          version = "0.11.2";
-          sha256 = "0qwcxr6m1xwhqmdl4pccjgpikpq1hgi2hgrva5abn8ixa2510hcy";
+        code-runner = buildVscodeMarketplaceExtension {
+          mktplcRef = {
+            name = "code-runner";
+            publisher = "formulahendry";
+            version = "0.11.2";
+            sha256 = "0qwcxr6m1xwhqmdl4pccjgpikpq1hgi2hgrva5abn8ixa2510hcy";
+          };
+          meta = {
+            license = lib.licenses.mit;
+          };
         };
-        meta = {
-          license = lib.licenses.mit;
+
+        terminal = buildVscodeMarketplaceExtension {
+          mktplcRef = {
+            publisher = "formulahendry";
+            name = "terminal";
+            version = "0.0.10";
+            sha256 = "sha256-9hGkD/mWGhwH0ACA3nUD75/XCIi6A8DiDVagfHwPRz4=";
+          };
+          meta = {
+            license = lib.licenses.mit;
+          };
         };
       };
 
