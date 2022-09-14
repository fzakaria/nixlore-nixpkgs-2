From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] make postgrest pkg configurable
Date: Wed, 14 Sep 2022 15:10:11 +0000
Message-ID: <191201.patch.926fbd7db7be@nixpkgs.nixlore.dev>
In-Reply-To: <191201@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201/commits/926fbd7db7be4e280b8b91f4cb5ef41f1a9925d0
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/postgrest.nix | 9 ++++++++-
 nixos/tests/postgrest.nix                       | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
index 1c00c3bf0b99..0d8ee6fa839e 100644
--- a/nixos/modules/services/networking/postgrest.nix
+++ b/nixos/modules/services/networking/postgrest.nix
@@ -71,6 +71,13 @@ in {
         Port for the database.
       '';
     };
+    package = mkOption {
+      type = types.package;
+      default = pkgs.haskellPackages.postgrest;
+      description = mdDoc ''
+        postgrest package override.
+      '';
+    };
     anonRole = mkOption {
       type = types.str;
       example = "anon";
@@ -108,7 +115,7 @@ in {
           db-schema = "${cfg.postgresSchema}"
           ${cfg.extraConf}
         '';
-      in "${pkgs.haskellPackages.postgrest}/bin/postgrest ${postgrestConfig}";
+      in "${cfg.package}/bin/postgrest ${postgrestConfig}";
     };
   };
 }
diff --git a/nixos/tests/postgrest.nix b/nixos/tests/postgrest.nix
index 99cedf9fd11d..126a78ec22b1 100644
--- a/nixos/tests/postgrest.nix
+++ b/nixos/tests/postgrest.nix
@@ -47,6 +47,7 @@ import ./make-test-python.nix ({pkgs, ...}: {
         anonRole = "anon";
         postgresDatabase = "postgres";
         enable = true;
+        package = pkgs.haskellPackages.postgrest;
       };
     };
   };
