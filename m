From: "Luis" <admin@luiscaldas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] added more options to chromium
Date: Thu, 18 Aug 2022 15:21:07 +0000
Message-ID: <187300.patch.b6efd96e7230@nixpkgs.nixlore.dev>
In-Reply-To: <187300@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300/commits/b6efd96e7230ad11883b9a2cee9eb46dea8e2a44
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 78 +++++++++++++++++++++++++----
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 98eb071e6144..436ee114aaaa 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -74,6 +74,25 @@ in
           "https://encrypted.google.com/complete/search?output=chrome&q={searchTerms}";
       };
 
+      initialOpts = mkOption {
+        type = types.attrs;
+        description = ''
+          Default preferences to be set at first startup.
+          <link xlink:href="https://support.google.com/chrome/a/answer/187948?hl=en">https://support.google.com/chrome/a/answer/187948?hl=en</link>
+        '';
+        default = {};
+        example = literalExpression ''
+          {
+            "webkit" = {
+              "webprefs" = {
+                "default_fixed_font_size" = 12;
+                "default_font_size" = 12;
+              };
+            };
+          }
+        '';
+      };
+
       extraOpts = mkOption {
         type = types.attrs;
         description = ''
@@ -96,20 +115,61 @@ in
           }
         '';
       };
+
+      recommendedOpts = mkOption {
+        type = types.attrs;
+        description = ''
+          Recommended chromium policy options.
+          Recommended policies can be changed by the user.
+        '';
+        default = {};
+        example = literalExpression ''
+          {
+            "BrowserSignin" = 0;
+            "SyncDisabled" = true;
+            "PasswordManagerEnabled" = false;
+            "SpellcheckEnabled" = true;
+          }
+        '';
+      };
+
     };
   };
 
   ###### implementation
 
   config = lib.mkIf cfg.enable {
-    # for chromium
-    environment.etc."chromium/policies/managed/default.json".text = builtins.toJSON defaultProfile;
-    environment.etc."chromium/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
-    # for google-chrome https://www.chromium.org/administrators/linux-quick-start
-    environment.etc."opt/chrome/policies/managed/default.json".text = builtins.toJSON defaultProfile;
-    environment.etc."opt/chrome/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
-    # for brave
-    environment.etc."brave/policies/managed/default.json".text = builtins.toJSON defaultProfile;
-    environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
+
+    environment.etc = let
+
+      # Base folders for different browsers
+      baseFolders = [
+        "chromium"
+        "opt/chrome"
+        "brave"
+      ];
+
+      # Default file structure for each browser folder
+      commonStructure = let
+        addText = input: { text = input; };
+      in {
+        "master_preferences" = addText (builtins.toJSON cfg.initialOpts);
+        "initial_preferences" = addText (builtins.toJSON cfg.initialOpts);
+        "policies/managed/default.json" = addText (builtins.toJSON defaultProfile);
+        "policies/managed/extra.json" = addText (builtins.toJSON cfg.extraOpts);
+        "policies/recommended/default.json" = addText (builtins.toJSON cfg.recommendedOpts);
+      };
+
+      # Build full file list
+      allFiles = let
+        fullListFiles = map (
+          folder:
+            lib.mapAttrsToList (name: value: { name = "${folder}/${name}"; inherit value; }) commonStructure
+        ) baseFolders;
+      in builtins.listToAttrs (lib.flatten fullListFiles);
+
+    in allFiles;
+
   };
+
 }
