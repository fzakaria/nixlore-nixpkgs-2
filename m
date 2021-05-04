From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keycloak.tests: Make sure databaseUsername is either ignored...
Date: Tue, 04 May 2021 12:36:06 +0000
Message-ID: <121689.patch.3c80175e6eb0@nixpkgs.nixlore.dev>
In-Reply-To: <121689@nixpkgs.nixlore.dev>
References: <121689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121689/commits/3c80175e6eb0245022fa08688d613967a098c6e5
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...or used correctly.
---
 nixos/tests/keycloak.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 45d8677af567..136e83b3e021 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -20,6 +20,7 @@ let
           services.keycloak = {
             enable = true;
             inherit frontendUrl databaseType initialAdminPassword;
+            databaseUsername = "bogus";
             databasePasswordFile = pkgs.writeText "dbPassword" "wzf6vOCbPp6cqTH";
           };
           environment.systemPackages = with pkgs; [
