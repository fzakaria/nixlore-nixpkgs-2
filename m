From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] keycloak-discord: fix installPhase
Date: Sun, 03 Oct 2021 18:28:02 +0000
Message-ID: <140406.patch.467c3cc4cd9d@nixpkgs.nixlore.dev>
In-Reply-To: <140406@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406/commits/467c3cc4cd9ddf546945deb7d6b515f42293adfe
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
