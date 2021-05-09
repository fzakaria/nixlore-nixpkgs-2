From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mariadb-galera: don't produce symlink loop
Date: Sun, 09 May 2021 13:22:21 +0000
Message-ID: <122343.patch.59eba3aa9c97@nixpkgs.nixlore.dev>
In-Reply-To: <122343@nixpkgs.nixlore.dev>
References: <122343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122343/commits/59eba3aa9c97a55ecf60c86cfa263d9cb38ddbda
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as sugested by Izorkin
---
 pkgs/servers/sql/mariadb/galera/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
index cbee434d89b9..2b387db66cdc 100644
--- a/pkgs/servers/sql/mariadb/galera/default.nix
+++ b/pkgs/servers/sql/mariadb/galera/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     # for backwards compatibility
-    ln -s . $out/lib/galera
+    mkdir $out/lib/galera
+    ln -s $out/lib/libgalera_smm.so $out/lib/galera/libgalera_smm.so
   '';
 
   meta = with lib; {
