From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode.phptools-vscode: fix eval i686-linux
Date: Tue, 16 May 2023 16:12:41 +0000
Message-ID: <232259.patch.96308a0e065d@nixpkgs.nixlore.dev>
In-Reply-To: <232259@nixpkgs.nixlore.dev>
References: <232259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232259/commits/96308a0e065d5aa8d213fb355a3b4884e711c817
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7262ecc75c24..4e9106ec088c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -861,7 +861,7 @@ let
           name = "phptools-vscode";
           publisher = "devsense";
           version = "1.33.13032";
-        } // sources.${stdenv.system};
+        } // sources.${stdenv.system} or throw "Unsupported system: ${stdenv.system}";
 
         nativeBuildInputs = [
           autoPatchelfHook
