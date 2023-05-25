From: "Hervy Qurrotul Ainur Rozi" <hervyqa@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r: init at 2.8.0
Date: Thu, 25 May 2023 13:57:06 +0000
Message-ID: <233997.patch.64a1f0c01950@nixpkgs.nixlore.dev>
In-Reply-To: <233997@nixpkgs.nixlore.dev>
References: <233997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233997/commits/64a1f0c019501a9caa5550601fa579a3f76f2c71
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 10 ++++++++++
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ae163ca951fa..43594a23ec00 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6276,6 +6276,16 @@
     githubId = 1401179;
     name = "Guanpeng Xu";
   };
+  hervyqa = {
+    email = "hervyqa@proton.me";
+    matrix = "@hervyqa:matrix.org";
+    github = "hervyqa";
+    githubId = 45872139;
+    name = "Hervy Qurrotul Ainur Rozi";
+    keys = [{
+      fingerprint = "BD76 C87F BB70 F811 F3AB  6E15 65AA 5771 8516 1EB8";
+    }];
+  };
   hexa = {
     email = "hexa@darmstadt.ccc.de";
     matrix = "@hexa:lossy.network";
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f356047b7489..37272d27baf5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2498,6 +2498,23 @@ let
         };
       };
 
+      reditorsupport.r = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "r";
+          publisher = "REditorSupport";
+          version = "2.8.0";
+          sha246 = "sha256-vapZKVBoDln12aBTUG9ipW425FXTWBqhjX2mQf+BAZw=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r/changelog";
+          description = "R Extension for Visual Studio Code";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=REditorSupport.r";
+          homepage = "https://github.com/REditorSupport/vscode-R";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.hervyqa ];
+        };
+      };
+
       richie5um2.snake-trail = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "snake-trail";
