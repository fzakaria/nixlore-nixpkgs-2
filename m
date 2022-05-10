From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] add platformio-ide vscode extension
Date: Tue, 10 May 2022 10:54:48 +0000
Message-ID: <172321.patch.43586ab9088c@nixpkgs.nixlore.dev>
In-Reply-To: <172321@nixpkgs.nixlore.dev>
References: <172321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172321/commits/43586ab9088ce50127a94a9ca8b772bfa5b0ad76
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix           | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index db018bfb67ef..cfa801eb3242 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1650,6 +1650,19 @@ let
         };
       };
 
+      platformio.platformio-ide = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "platformio-ide";
+          publisher = "platformio";
+          version = "2.4.3";
+          sha256 = "a4f3ee915d0b67f645a7943e3bb321b822b93f1d453f2d44373976d51a3b2850";
+        };
+        buildInputs = [];
+        meta = {
+          license = lib.licenses.asl20;
+        };
+      };
+
       redhat.java = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "java";
