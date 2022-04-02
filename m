From: =?utf-8?q?Rasmus_Pr=C3=A9centh?= <rasmus@precenth.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docker-registry: fix extraConfig docs
Date: Sat, 02 Apr 2022 20:12:28 +0000
Message-ID: <166964.patch.757ab73bc4bf@nixpkgs.nixlore.dev>
In-Reply-To: <166964@nixpkgs.nixlore.dev>
References: <166964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166964/commits/757ab73bc4bf87e7acbc3306c54841ecba6a3c40
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/docker-registry.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
index cb68a29c530b..a5b3cdf0660b 100644
--- a/nixos/modules/services/misc/docker-registry.nix
+++ b/nixos/modules/services/misc/docker-registry.nix
@@ -92,7 +92,12 @@ in {
 
     extraConfig = mkOption {
       description = ''
-        Docker extra registry configuration via environment variables.
+        Docker extra registry configuration.
+      '';
+      example = literalExpression ''
+        {
+          log.level = "debug";
+        }
       '';
       default = {};
       type = types.attrs;
