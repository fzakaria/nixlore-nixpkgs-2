From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wordpress-core: init
Date: Mon, 29 Aug 2022 21:32:18 +0000
Message-ID: <188863.patch.63c4bd3e07bd@nixpkgs.nixlore.dev>
In-Reply-To: <188863@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863/commits/63c4bd3e07bdc6fe7a4b1426ecbfe560d5892320
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix      |  3 ++-
 pkgs/servers/web-apps/wordpress/wordpress-core.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix                    |  2 ++
 3 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/web-apps/wordpress/wordpress-core.nix

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index dad83448e2f5..82851e6ceb66 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -82,7 +82,8 @@ let
           type = types.package;
           default = pkgs.wordpress;
           defaultText = literalExpression "pkgs.wordpress";
-          description = lib.mdDoc "Which WordPress package to use.";
+          example = literalExample "pkgs.wordpress-core";
+          description = lib.mdDoc "Which WordPress package to use. Use pkgs.wordpress-core for a version without the default plugins and theme.";
         };
 
         uploadsDir = mkOption {
diff --git a/pkgs/servers/web-apps/wordpress/wordpress-core.nix b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
new file mode 100644
index 000000000000..a4954f734959
--- /dev/null
+++ b/pkgs/servers/web-apps/wordpress/wordpress-core.nix
@@ -0,0 +1,10 @@
+{ wordpress }:
+
+wordpress.overrideAttrs (oldAttrs: {
+  pname = "wordpress-core";
+
+  installPhase = oldAttrs.installPhase + ''
+    rm -r $out/share/wordpress/wp-content/plugins/*
+    rm -r $out/share/wordpress/wp-content/themes/*
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 739d6ea6e424..700f528ef816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36195,6 +36195,8 @@ with pkgs;
 
   wordpress = callPackage ../servers/web-apps/wordpress { };
 
+  wordpress-core = callPackage ../servers/web-apps/wordpress/wordpress-core.nix { };
+
   wprecon = callPackage ../tools/security/wprecon { };
 
   wraith = callPackage ../applications/networking/irc/wraith { };
