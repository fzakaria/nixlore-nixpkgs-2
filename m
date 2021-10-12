From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/cloudflared: add description to package
Date: Tue, 12 Oct 2021 05:36:47 +0000
Message-ID: <141330.patch.44493fa71916@nixpkgs.nixlore.dev>
In-Reply-To: <141330@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330/commits/44493fa719161406c851f4bc5b2dced6d9e052e4
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 586280b9b43b..2ba2b6140c2a 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -15,6 +15,8 @@ in
       package = lib.mkOption {
         type = lib.types.package;
         default = pkgs.cloudflared;
+        description = "The cloudflared package to use";
+        example = literalExpression ''pkgs.cloudflared'';
       };
       config = lib.mkOption {
         type = settingsFormat.type;
@@ -30,8 +32,8 @@ in
 
       configFile = mkOption {
         type = types.path;
-        example = literalExpression ''"/etc/cloudflared/config.yaml"'';
         description = "Path to cloudflared config.yaml.";
+        example = literalExpression ''"/etc/cloudflared/config.yaml"'';
       };
     };
   };
