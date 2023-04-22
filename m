From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] vscode-extension.code-translate: init at 1.0.20
Date: Sat, 22 Apr 2023 10:20:47 +0000
Message-ID: <227581.patch.2fab3dec74d1@nixpkgs.nixlore.dev>
In-Reply-To: <227581@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581/commits/2fab3dec74d139e015ecfc29d9f2c6b673d6c8db
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index d0620f1efe10..e67ad34dc996 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -665,6 +665,32 @@ let
         };
       };
 
+      w88975.code-translate = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "code-translate";
+          publisher = "w88975";
+          version = "1.0.20";
+          sha256 = "sha256-blqLK7S+RmEoyr9zktS5/SNC0GeSXnNpbhltyajoAfw=";
+        };
+        meta = {
+          description  = "A pure vscode translation plug-in";
+          longDescription = ''
+            Code Translate 是一款纯粹的滑词翻译软件
+
+            无侵入式的显示翻译结果: 与VS Code代码分析完美结合
+            强大的单词拆分能力: 支持驼峰, 下划线形式等各种单词拆分
+            丰富的本地词库: 包含 340 万+离线单词, 支持各种生僻单词
+            基于丰富的本地词库: Code Translate 拥有超快的查询速度, 每个单词在基本在 10ms 内可查询完毕
+            多端支持: VS Code 桌面版 和 VS Code Online 版本, 插件均可支持
+          '';
+          repositories = "https://github.com/w88975/code-translate-vscode";
+          changelog = "https://marketplace.visualstudio.com/items/w88975.code-translate/changelog";
+          homepage = "https://marketplace.visualstudio.com/items?itemName=w88975.code-translate";
+          license = lib.licenses.mit;
+          maintainers = with lib.maintainers; [ onedragon ];
+        };
+      };
+      
       colejcummins.llvm-syntax-highlighting = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "llvm-syntax-highlighting";
