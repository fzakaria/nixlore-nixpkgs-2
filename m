From: "Jonathan del Strother" <me@delstrother.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manticoresearch: support indexing mysql sources
Date: Fri, 09 Dec 2022 16:31:41 +0000
Message-ID: <205323.patch.ce042ea86f82@nixpkgs.nixlore.dev>
In-Reply-To: <205323@nixpkgs.nixlore.dev>
References: <205323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205323/commits/ce042ea86f8219b936c3b0ac96e5329d5b4b22f7
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/manticoresearch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
index a2d77d03cc5c..2611798248a6 100644
--- a/pkgs/servers/search/manticoresearch/default.nix
+++ b/pkgs/servers/search/manticoresearch/default.nix
@@ -58,12 +58,16 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DWITH_GALERA=0"
+    "-DWITH_MYSQL=1"
+    "-DMYSQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
+    "-DMYSQL_LIB=${mariadb-connector-c.out}/lib/mariadb/libmysqlclient.a"
   ];
 
   meta = with lib; {
     description = "Easy to use open source fast database for search";
     homepage = "https://manticoresearch.com";
     license = licenses.gpl2;
+    mainProgram = "searchd";
     maintainers = with maintainers; [ jdelStrother ];
     platforms = platforms.all;
   };
