From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add 1password extension for vscode
Date: Mon, 27 Jun 2022 13:31:34 +0000
Message-ID: <179339.patch.2ff4f64c7d70@nixpkgs.nixlore.dev>
In-Reply-To: <179339@nixpkgs.nixlore.dev>
References: <179339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179339/commits/2ff4f64c7d70a4dba5806eed2f0d928c1e045e72
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ae65dc33d613..c3425665743a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -42,6 +42,18 @@ let
           maintainers = with lib.maintainers; [ kamadorueda ];
         };
       };
+      
+      _1Password.op-vscode = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "1Password";
+          name = "op-vscode";
+          version = "1.0.0";
+          sha256 = "sha256-ZeKTP3WKjyuR/ryBdJRHXJT+l2gbY4QnWNTsN9+4nOA=";
+        };
+        meta = {
+          license = lib.licenses.mit;
+        };
+      };
 
       a5huynh.vscode-ron = buildVscodeMarketplaceExtension {
         mktplcRef = {
