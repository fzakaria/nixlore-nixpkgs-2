From: "Peder Refsnes" <peder.refsnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_fdw: init at version REL-2_8_0
Date: Sat, 15 Oct 2022 20:41:00 +0000
Message-ID: <196194.patch.3297ae9327dc@nixpkgs.nixlore.dev>
In-Reply-To: <196194@nixpkgs.nixlore.dev>
References: <196194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196194/commits/3297ae9327dce3890de056fb15e17ac4740ff6af
X-GitHub-Login: handerpeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/servers/sql/postgresql/ext/mysql_fdw.nix | 28 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/mysql_fdw.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0a0de3d980ad..e9d60b1ab70a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5240,6 +5240,12 @@
     githubId = 1742172;
     name = "Hamish Hutchings";
   };
+  hanDerPeder = {
+    email = "peder.refsnes@gmail.com";
+    github = "hanDerPeder";
+    githubId = 97645;
+    name = "Peder Refsnes";
+  };
   hanemile = {
     email = "mail@emile.space";
     github = "HanEmile";
diff --git a/pkgs/servers/sql/postgresql/ext/mysql_fdw.nix b/pkgs/servers/sql/postgresql/ext/mysql_fdw.nix
new file mode 100644
index 000000000000..7b9646f65fe8
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/mysql_fdw.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, postgresql, libmysqlclient }:
+stdenv.mkDerivation rec {
+  pname = "mysql_fdw";
+  version = "REL-2_8_0";
+
+  src = fetchFromGitHub {
+    owner  = "EnterpriseDB";
+    repo   =  pname;
+    rev    = "d9860baa463cd9f4878dcaccb96dd8432d5ea36f";
+    sha256 = "sha256-P/D67rn2uNFjMt/eTyjZ1VWUCIwW6XHW5zMQkV/X6jo=";
+  };
+
+  buildPhase = "USE_PGXS=1 make";
+  installPhase = ''
+    install -D mysql_fdw.so -t $out/lib/
+    install -D ./{mysql_fdw--1.0--1.1.sql,mysql_fdw--1.0.sql,mysql_fdw--1.1.sql,mysql_fdw.control} -t $out/share/postgresql/extension
+  '';
+
+  buildInputs = [ postgresql libmysqlclient ];
+
+  meta = with lib; {
+    description = "This PostgreSQL extension implements a Foreign Data Wrapper (FDW) for MySQL";
+    homepage    = "https://github.com/EnterpriseDB/mysql_fdw";
+    maintainers = [ maintainers.hanDerPeder ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
