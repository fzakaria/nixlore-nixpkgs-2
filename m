From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postgresqlPackages.pg_rational: specify `platforms` and change formatting
Date: Mon, 24 May 2021 12:41:28 +0000
Message-ID: <124257.patch.227ebed78fa7@nixpkgs.nixlore.dev>
In-Reply-To: <124257@nixpkgs.nixlore.dev>
References: <124257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124257/commits/227ebed78fa7dead766c69beecce0a55080f687b
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_rational.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_rational.nix b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
index 68113a4ad75d..5cfd6240990f 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_rational.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_rational.nix
@@ -9,15 +9,13 @@ stdenv.mkDerivation rec {
   version = "0.0.2";
 
   src = fetchFromGitHub {
-    owner = "begriffs";
-    repo = "pg_rational";
-    rev = "v${version}";
+    owner  = "begriffs";
+    repo   = "pg_rational";
+    rev    = "v${version}";
     sha256 = "sha256-Sp5wuX2nP3KGyWw7MFa11rI1CPIKIWBt8nvBSsASIEw=";
   };
 
-  buildInputs = [
-    postgresql
-  ];
+  buildInputs = [ postgresql ];
 
   installPhase = ''
     runHook preInstall
@@ -33,8 +31,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Precise fractional arithmetic for PostgreSQL";
-    homepage = "https://github.com/begriffs/pg_rational";
+    homepage    = "https://github.com/begriffs/pg_rational";
     maintainers = with maintainers; [ netcrns ];
-    license = licenses.mit;
+    platforms   = postgresql.meta.platforms;
+    license     = licenses.mit;
   };
 }
