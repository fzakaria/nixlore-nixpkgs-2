From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] vscode-extensions.sumneko.lua: rename directory
Date: Sat, 18 Mar 2023 17:16:50 +0000
Message-ID: <221878.patch.c3f08c5b89a2@nixpkgs.nixlore.dev>
In-Reply-To: <221878@nixpkgs.nixlore.dev>
References: <221878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221878/commits/c3f08c5b89a2c8dddc88a1527c9e89f5a7cc40d3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../editors/vscode/extensions/lua/default.nix | 27 -------------------
 .../vscode/extensions/lua/remove-chmod.patch  | 16 -----------
 .../vscode/extensions/sumneko.lua/default.nix | 27 +++++++++++++++++++
 .../extensions/sumneko.lua/remove-chmod.patch | 16 +++++++++++
 5 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/editors/vscode/extensions/lua/default.nix
 delete mode 100644 pkgs/applications/editors/vscode/extensions/lua/remove-chmod.patch
 create mode 100644 pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bfc0c9f2612f..4c2814099bca 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2648,7 +2648,7 @@ let
         };
       };
 
-      sumneko.lua = callPackage ./lua { };
+      sumneko.lua = callPackage ./sumneko.lua { };
 
       svelte.svelte-vscode = buildVscodeMarketplaceExtension {
         mktplcRef = {
diff --git a/pkgs/applications/editors/vscode/extensions/lua/default.nix b/pkgs/applications/editors/vscode/extensions/lua/default.nix
deleted file mode 100644
index 6c9c72ca6094..000000000000
--- a/pkgs/applications/editors/vscode/extensions/lua/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, vscode-utils
-, lua-language-server
-}:
-
-vscode-utils.buildVscodeMarketplaceExtension {
-  mktplcRef = {
-    name = "lua";
-    publisher = "sumneko";
-    version = "3.5.6";
-    sha256 = "sha256-Unzs9rX/0MlQprSvScdBCCFMeLCaGzWsMbcFqSKY2XY=";
-  };
-
-  patches = [ ./remove-chmod.patch ];
-
-  postInstall = ''
-    ln -sf ${lua-language-server}/bin/lua-language-server \
-      $out/$installPrefix/server/bin/lua-language-server
-  '';
-
-  meta = with lib; {
-    description = "The Lua language server provides various language features for Lua to make development easier and faster.";
-    homepage = "https://marketplace.visualstudio.com/items?itemName=sumneko.lua";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lblasc ];
-  };
-}
diff --git a/pkgs/applications/editors/vscode/extensions/lua/remove-chmod.patch b/pkgs/applications/editors/vscode/extensions/lua/remove-chmod.patch
deleted file mode 100644
index 8b9028625aa8..000000000000
--- a/pkgs/applications/editors/vscode/extensions/lua/remove-chmod.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/client/out/languageserver.js b/client/out/languageserver.js
-index 6c7429c..6f53aa4 100644
---- a/client/out/languageserver.js
-+++ b/client/out/languageserver.js
-@@ -79,11 +79,9 @@ class LuaClient {
-                     break;
-                 case "linux":
-                     command = this.context.asAbsolutePath(path.join('server', binDir ? binDir : 'bin-Linux', 'lua-language-server'));
--                    yield fs.promises.chmod(command, '777');
-                     break;
-                 case "darwin":
-                     command = this.context.asAbsolutePath(path.join('server', binDir ? binDir : 'bin-macOS', 'lua-language-server'));
--                    yield fs.promises.chmod(command, '777');
-                     break;
-             }
-             let serverOptions = {
diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
new file mode 100644
index 000000000000..6c9c72ca6094
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/sumneko.lua/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, vscode-utils
+, lua-language-server
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "lua";
+    publisher = "sumneko";
+    version = "3.5.6";
+    sha256 = "sha256-Unzs9rX/0MlQprSvScdBCCFMeLCaGzWsMbcFqSKY2XY=";
+  };
+
+  patches = [ ./remove-chmod.patch ];
+
+  postInstall = ''
+    ln -sf ${lua-language-server}/bin/lua-language-server \
+      $out/$installPrefix/server/bin/lua-language-server
+  '';
+
+  meta = with lib; {
+    description = "The Lua language server provides various language features for Lua to make development easier and faster.";
+    homepage = "https://marketplace.visualstudio.com/items?itemName=sumneko.lua";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lblasc ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch b/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch
new file mode 100644
index 000000000000..8b9028625aa8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/sumneko.lua/remove-chmod.patch
@@ -0,0 +1,16 @@
+diff --git a/client/out/languageserver.js b/client/out/languageserver.js
+index 6c7429c..6f53aa4 100644
+--- a/client/out/languageserver.js
++++ b/client/out/languageserver.js
+@@ -79,11 +79,9 @@ class LuaClient {
+                     break;
+                 case "linux":
+                     command = this.context.asAbsolutePath(path.join('server', binDir ? binDir : 'bin-Linux', 'lua-language-server'));
+-                    yield fs.promises.chmod(command, '777');
+                     break;
+                 case "darwin":
+                     command = this.context.asAbsolutePath(path.join('server', binDir ? binDir : 'bin-macOS', 'lua-language-server'));
+-                    yield fs.promises.chmod(command, '777');
+                     break;
+             }
+             let serverOptions = {
