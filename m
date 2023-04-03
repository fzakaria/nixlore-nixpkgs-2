From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: remove use of alias 'mysql-client'
Date: Mon, 03 Apr 2023 22:06:50 +0000
Message-ID: <224544.patch.fd57d3dbf475@nixpkgs.nixlore.dev>
In-Reply-To: <224544@nixpkgs.nixlore.dev>
References: <224544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224544/commits/fd57d3dbf4750c0eef95d7cf44a0f0a555e20fe7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/ql.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 40b0956d38df..a7f6573ad93a 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -56,7 +56,7 @@ let
       nativeLibs = [ pkgs.glib pkgs.gobject-introspection ];
     });
     cl-mysql = super.cl-mysql.overrideLispAttrs (o: {
-      nativeLibs = [ pkgs.mysql-client ];
+      nativeLibs = [ pkgs.mariadb.client ];
     });
     clsql-postgresql = super.clsql-postgresql.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.postgresql.lib ];
@@ -68,7 +68,7 @@ let
       nativeLibs = [ pkgs.webkitgtk ];
     });
     dbd-mysql = super.dbd-mysql.overrideLispAttrs (o: {
-      nativeLibs = [ pkgs.mysql-client ];
+      nativeLibs = [ pkgs.mariadb.client ];
     });
     lla = super.lla.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.openblas ];
