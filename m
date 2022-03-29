From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.typescript: add mainProgram
Date: Tue, 29 Mar 2022 01:24:09 +0000
Message-ID: <166168.patch.d4a341915766@nixpkgs.nixlore.dev>
In-Reply-To: <166168@nixpkgs.nixlore.dev>
References: <166168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166168/commits/d4a341915766a65e0d61efb3e7cd71dbee9094e7
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 7582c50132ff..07ed3d19e4eb 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -452,6 +452,10 @@ let
       '';
     });
 
+    typescript = super.typescript.overrideAttrs (oldAttrs: {
+      meta = oldAttrs.meta // { mainProgram = "tsc"; };
+    });
+
     typescript-language-server = super.typescript-language-server.override {
       nativeBuildInputs = [ pkgs.makeWrapper ];
       postInstall = ''
