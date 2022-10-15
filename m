From: "Peder Refsnes" <peder.refsnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_fdw: init at version REL-2_8_0
Date: Sat, 15 Oct 2022 23:41:12 +0000
Message-ID: <196216.patch.dafe883adefb@nixpkgs.nixlore.dev>
In-Reply-To: <196216@nixpkgs.nixlore.dev>
References: <196216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196216/commits/dafe883adefb6571b4a675277d54acb7475317b3
X-GitHub-Login: handerpeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/servers/sql/postgresql/ext/mysql_fdw.nix | 34 +++++++++++++++++++
 pkgs/servers/sql/postgresql/packages.nix      |  2 ++
 3 files changed, 42 insertions(+)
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
index 000000000000..2c88462e07bf
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/mysql_fdw.nix
@@ -0,0 +1,34 @@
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
+  buildInputs = [ postgresql libmysqlclient ];
+
+  makeFlags = [ "USE_PGXS=1" ];
+
+  installPhase = ''
+    install -D -t $out/lib *.so
+    install -D -t $out/share/postgresql/extension *.control
+    install -D -t $out/share/postgresql/extension *.sql
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath ${libmysqlclient}/lib/mysql $out/lib/mysql_fdw.so
+  '';
+
+  meta = with lib; {
+    description = "MySQL Foreign Data Wrapper for PostgreSQL";
+    homepage    = "https://github.com/EnterpriseDB/mysql_fdw";
+    maintainers = with maintainers; [ hanDerPeder ];
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.postgresql;
+  };
+}
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index ee2dc04d05c9..4ebe76c1efa5 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -71,4 +71,6 @@ self: super: {
     rum = super.callPackage ./ext/rum.nix { };
 
     wal2json = super.callPackage ./ext/wal2json.nix { };
+
+    mysql_fdw = super.callPackage ./ext/mysql_fdw.nix { };
 }
