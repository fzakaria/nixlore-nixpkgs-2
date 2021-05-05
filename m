From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/keycloak: frontendUrl always needs to be suffixed with /
Date: Wed, 05 May 2021 09:08:31 +0000
Message-ID: <121778.patch.83e406e97ab0@nixpkgs.nixlore.dev>
In-Reply-To: <121778@nixpkgs.nixlore.dev>
References: <121778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121778/commits/83e406e97ab0feb90bfd2925fcf3ed5b01236591
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some places, Keycloak expects the frontendUrl to end with `/`, so
let's make sure it always does.
---
 nixos/modules/services/web-apps/keycloak.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 8986e9fb0abe..38ade3560dee 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -54,6 +54,7 @@ in
 
     frontendUrl = lib.mkOption {
       type = lib.types.str;
+      apply = x: if lib.hasSuffix "/" x then x else x + "/";
       example = "keycloak.example.com/auth";
       description = ''
         The public URL used as base for all frontend requests. Should
