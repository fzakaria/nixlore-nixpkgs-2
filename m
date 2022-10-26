From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/nixos/postgress: Mention extensions in upgrading
Date: Wed, 26 Oct 2022 13:27:12 +0000
Message-ID: <197906.patch.e598636243c6@nixpkgs.nixlore.dev>
In-Reply-To: <197906@nixpkgs.nixlore.dev>
References: <197906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197906/commits/e598636243c6080420153ab24af472a610e7a4ee
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is easy to miss and can lead to annoying failures.
---
 nixos/modules/services/databases/postgresql.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index d113f5ed1c45..a442008db8a0 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -74,7 +74,10 @@ Type "help" for help.
   <xref linkend="opt-environment.systemPackages" /> = [
     (let
       # XXX specify the postgresql package you'd like to upgrade to.
-      newPostgres = pkgs.postgresql_13;
+      # Do not forget to list the extensions you need.
+      newPostgres = pkgs.postgresql_13.withPackages (pp: [
+        # pp.plv8
+      ]);
     in pkgs.writeScriptBin "upgrade-pg-cluster" ''
       set -eux
       # XXX it's perhaps advisable to stop all services that depend on postgresql
