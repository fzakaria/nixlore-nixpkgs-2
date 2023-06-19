From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: add fonts.fontconfig.hinting.interpreterVersion
Date: Mon, 19 Jun 2023 22:50:56 +0000
Message-ID: <238655.patch.7962e6715f9c@nixpkgs.nixlore.dev>
In-Reply-To: <238655@nixpkgs.nixlore.dev>
References: <238655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238655/commits/7962e6715f9c338b78331bc665dbf27739fb8ced
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/fonts/fontconfig.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 2eee5cd34d06..2040eb4135b3 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -402,6 +402,19 @@ in
               in
               lib.warnIf (lib.hasPrefix "hint" val) warning val';
           };
+
+          interpreterVersion = mkOption {
+            type = types.nullOr types.int;
+            default = null;
+            description = lib.mdDoc ''
+              Subpixel hinting mode can be chosen by setting the TrueType
+              interpreter version. The available settings are:
+
+              - 35: Classic mode (default in 2.6)
+              - 38: Infinality mode
+              - 40: Minimal mode (default in 2.7)
+            '';
+          };
         };
 
         includeUserConf = mkOption {
@@ -523,6 +536,10 @@ in
     (mkIf cfg.enable {
       fonts.fontconfig.confPackages = [ confPkg ];
     })
+    (mkIf (cfg.enable && cfg.hinting.interpreterVersion != null) {
+      environment.sessionVariables.FREETYPE_PROPERTIES =
+        "truetype:interpreter-version=${toString cfg.hinting.interpreterVersion}";
+    })
   ];
 
 }
