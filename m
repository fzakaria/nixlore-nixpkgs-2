From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to disable aliases regardless of where nixpkgs is imported
Date: Thu, 17 Nov 2022 11:49:07 +0000
Message-ID: <201619.patch.19fa46203349@nixpkgs.nixlore.dev>
In-Reply-To: <201619@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619/commits/19fa4620334902a642aa9edfd5f897e48c3b4bf9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index a47655f11424..9558ad648261 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -61,7 +61,14 @@ let
 
     allowAliases = mkOption {
       type = types.bool;
-      default = true;
+      default =
+        let
+          envVar = builtins.getEnv "NIXPKGS_ALLOW_ALIASES";
+        in
+        if envVar != ""
+        then envVar != "0"
+        else true;
+      defaultText = literalMD ''`true` unless `getEnv "NIXPKGS_ALLOW_ALIASES" == "0"`'';
       description = lib.mdDoc ''
         Whether to expose old attribute names for compatibility.
 
