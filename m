From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wordpress-core: init at 5.7.2
Date: Tue, 01 Sep 2020 14:50:57 +0000
Message-ID: <96910.patch.5ef625bf391e@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910/commits/5ef625bf391e915fe915ee806e6544f5d844f258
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
index 6f1ef815bc46..b7691b5fef16 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -87,7 +87,8 @@ let
         package = mkOption {
           type = types.package;
           default = pkgs.wordpress;
-          description = "Which WordPress package to use.";
+          example = literalExample "pkgs.wordpress-core";
+          description = "Which WordPress package to use. Use pkgs.wordpress-core for a version without the default plugins and theme.";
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
index 8d6d2b4248ee..a7a68f6d1cdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32379,6 +32379,8 @@ with pkgs;
 
   wordpress = callPackage ../servers/web-apps/wordpress { };
 
+  wordpress-core = callPackage ../servers/web-apps/wordpress/wordpress-core.nix { };
+
   wprecon = callPackage ../tools/security/wprecon { };
 
   wraith = callPackage ../applications/networking/irc/wraith {
