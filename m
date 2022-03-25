From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] keycloak-discord: fix installPhase
Date: Fri, 25 Mar 2022 18:05:43 +0000
Message-ID: <165776.patch.12fbf4e3553b@nixpkgs.nixlore.dev>
In-Reply-To: <165776@nixpkgs.nixlore.dev>
References: <165776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165776/commits/12fbf4e3553b4b7f2989cedcf96ae3075a3d5778
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 467c3cc4cd9ddf546945deb7d6b515f42293adfe)
---
 pkgs/servers/keycloak/keycloak-discord/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/keycloak/keycloak-discord/default.nix b/pkgs/servers/keycloak/keycloak-discord/default.nix
index 710e66eb747b..047bc67fbc56 100644
--- a/pkgs/servers/keycloak/keycloak-discord/default.nix
+++ b/pkgs/servers/keycloak/keycloak-discord/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
+    mkdir -p "$out"
     install "$src" "$out/${pname}-ear-${version}.ear"
   '';
 
