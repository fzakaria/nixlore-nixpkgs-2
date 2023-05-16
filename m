From: "Sheldon Neuberger" <sneuberger@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodeEnv: add parens to fix optionals invocation in vscodeEnv.nix
Date: Tue, 16 May 2023 04:33:51 +0000
Message-ID: <232151.patch.09aaa3d4f893@nixpkgs.nixlore.dev>
In-Reply-To: <232151@nixpkgs.nixlore.dev>
References: <232151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232151/commits/09aaa3d4f89318a14691871696355bd000bced88
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow operator precedence changed and lib.optionals is receiving the
pathExists function as its first argument, unless we add these parens.
---
 pkgs/applications/editors/vscode/extensions/vscodeEnv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vscodeEnv.nix b/pkgs/applications/editors/vscode/extensions/vscodeEnv.nix
index 818cca51772a..3ad90604c9be 100644
--- a/pkgs/applications/editors/vscode/extensions/vscodeEnv.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscodeEnv.nix
@@ -25,7 +25,7 @@
 }:
 let
   mutableExtensionsFilePath = toString mutableExtensionsFile;
-  mutableExtensions = lib.optionals builtins.pathExists mutableExtensionsFile (import mutableExtensionsFilePath);
+  mutableExtensions = lib.optionals (builtins.pathExists mutableExtensionsFile) (import mutableExtensionsFilePath);
   vscodeWithConfiguration = import ./vscodeWithConfiguration.nix {
     inherit lib writeShellScriptBin extensionsFromVscodeMarketplace;
     vscodeDefault = vscode;
