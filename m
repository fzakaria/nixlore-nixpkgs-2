From: "M. A" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: Substitute path to mysqldump
Date: Thu, 11 Aug 2022 21:45:55 +0000
Message-ID: <186172.patch.62709e189f03@nixpkgs.nixlore.dev>
In-Reply-To: <186172@nixpkgs.nixlore.dev>
References: <186172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186172/commits/62709e189f0345ecbdf0399e8f148771978ffd98
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snipe-IT has an internal command for backup creation
(i.e. `snipe-it snipeit:backup`) which relies on a hardcoded path to
the `mysqldump` binary.

(cherry picked from commit f6c77b183fc8938f9482c67f98cd7f5d7500204c)
---
 pkgs/servers/web-apps/snipe-it/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
index 43a1b8bbce6e..02d75b9c009c 100644
--- a/pkgs/servers/web-apps/snipe-it/default.nix
+++ b/pkgs/servers/web-apps/snipe-it/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, stdenv, lib, fetchFromGitHub, dataDir ? "/var/lib/snipe-it" }:
+{ pkgs, stdenv, lib, fetchFromGitHub, dataDir ? "/var/lib/snipe-it", mariadb }:
 
 let
   package = (import ./composition.nix {
@@ -17,6 +17,7 @@ let
       ln -s ${dataDir}/public/uploads $out/public/uploads
       ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
       chmod +x $out/artisan
+      substituteInPlace config/database.php --replace "env('DB_DUMP_PATH', '/usr/local/bin')" "env('DB_DUMP_PATH', '${mariadb}/bin')"
     '';
   });
 
