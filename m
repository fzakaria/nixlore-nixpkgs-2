From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: don't use mysql-client alias
Date: Tue, 04 Apr 2023 00:43:48 +0000
Message-ID: <224555.patch.df3557794668@nixpkgs.nixlore.dev>
In-Reply-To: <224555@nixpkgs.nixlore.dev>
References: <224555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224555/commits/df3557794668eb16d3c763a653fc6d987cc94347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/ql.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 40b0956d38df..4cc028e9f206 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -56,7 +56,7 @@ let
       nativeLibs = [ pkgs.glib pkgs.gobject-introspection ];
     });
     cl-mysql = super.cl-mysql.overrideLispAttrs (o: {
-      nativeLibs = [ pkgs.mysql-client ];
+      nativeLibs = [ pkgs.mysql.client ];
     });
     clsql-postgresql = super.clsql-postgresql.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.postgresql.lib ];
@@ -68,7 +68,7 @@ let
       nativeLibs = [ pkgs.webkitgtk ];
     });
     dbd-mysql = super.dbd-mysql.overrideLispAttrs (o: {
-      nativeLibs = [ pkgs.mysql-client ];
+      nativeLibs = [ pkgs.mysql.client ];
     });
     lla = super.lla.overrideLispAttrs (o: {
       nativeLibs = [ pkgs.openblas ];
