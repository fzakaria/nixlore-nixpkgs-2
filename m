From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions: use recursiveExtends
Date: Tue, 24 Nov 2020 23:12:34 +0000
Message-ID: <104817.patch.3542f118f1aa@nixpkgs.nixlore.dev>
In-Reply-To: <104817@nixpkgs.nixlore.dev>
References: <104817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104817/commits/3542f118f1aa61f25ac9fc4edeef007cf885bd3c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index bc00f82f19b7..b1b72bd88d22 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -247,9 +247,10 @@ let
       WakaTime.vscode-wakatime = callPackage ./wakatime {};
     };
 
+    # overlays
     aliases = self: super: {
       # aliases
-      ms-vscode = lib.recursiveUpdate super.ms-vscode { inherit (super.golang) Go; };
+      ms-vscode.Go = super.golang.Go;
     };
 
     # TODO: add overrides overlay, so that we can have a generated.nix
@@ -258,6 +259,6 @@ let
     # overlays will be applied left to right, overrides should come after aliases.
     overlays = lib.optionals (config.allowAliases or true) [ aliases ];
 
-    toFix = lib.foldl' (lib.flip lib.extends) baseExtensions overlays;
+    toFix = lib.foldl' (lib.flip lib.fixedPoints.recursiveExtends) baseExtensions overlays;
 in
   lib.fix toFix
