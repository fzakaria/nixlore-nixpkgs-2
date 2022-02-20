From: "jx11r" <jx11r@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/qtile: add wayland backend and improved code
Date: Sun, 20 Feb 2022 17:05:16 +0000
Message-ID: <161087.patch.61dc2f749bc3@nixpkgs.nixlore.dev>
In-Reply-To: <161087@nixpkgs.nixlore.dev>
References: <161087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161087/commits/61dc2f749bc3eb73abfa09154fba4f2c984fad2a
X-GitHub-Login: jx11r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/qtile.nix    | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 5021981674bb..95440af9cf89 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -17,16 +17,27 @@ in
         default = pkgs.qtile;
         defaultText = literalExpression "pkgs.qtile";
         example = literalExpression "pkgs.unstable.qtile";
-        description = "Qtile package to use.";
+        description = ''
+          Qtile package to use.
+        '';
       };
 
       configFile = mkOption {
         type = with types; nullOr path;
         default = null;
-        example = literalExpression "/path/to/your/config.py";
+        defaultText = literalExpression "~/.config/qtile/config.py";
+        example = literalExpression "./your_config.py";
         description = ''
           Path to the qtile configuration file.
-          If null, $HOME/.config/qtile/config.py will be used.
+        '';
+      };
+
+      backend = mkOption {
+        type = types.enum [ "x11" "wayland" ];
+        default = "x11";
+        description = ''
+          Backend to use in qtile:
+          <option>x11</option> or <option>wayland</option>.
         '';
       };
     };
@@ -36,9 +47,9 @@ in
     services.xserver.windowManager.session = [{
       name = "qtile";
       start = ''
-        ${qtile}/bin/qtile start ${optionalString (cfg.configFile != null)
-          "--config \"${cfg.configFile}\""
-        } &
+        ${qtile}/bin/qtile start -b ${cfg.backend} \
+        ${optionalString (cfg.configFile != null)
+        "--config \"${cfg.configFile}\""} &
         waitPID=$!
       '';
     }];
