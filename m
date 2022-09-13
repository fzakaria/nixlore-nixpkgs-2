From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] writePSQLFile: init
Date: Tue, 13 Sep 2022 17:02:36 +0000
Message-ID: <191090.patch.11e5e39f6e62@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090/commits/11e5e39f6e62cb47646006d341a7082fe2a8d6e6
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a function called writePSQLFile which validates the input SQL text,
by running it through postgresql via the postgresqlTestHook
---
 pkgs/build-support/writers/default.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index 9fbc571daab4..6906188ef0c2 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -217,6 +217,28 @@ let
     gixy $out
   '';
 
+  /*
+   * Writes a validated, syntax checked sql file /nix/store/<store path>.sql
+   * via checkPhase by loading it into postgresql
+   *
+   * Example:
+   * writePSQLFile {} "foo" "CREATE DATABASE my_api;"
+   * }
+  */
+  writePSQLFile = { postgresql ? pkgs.postgresql }: name: text:
+    pkgs.writeTextFile {
+      name = "${name}.sql";
+      inherit text;
+      checkInputs = with pkgs; [ postgresqlTestHook postgresql ];
+      checkPhase =
+        ''
+          postgresqlTestUserOptions="LOGIN SUPERUSER"
+          runHook preCheck
+          ${postgresql}/bin/psql -v ON_ERROR_STOP=1 -f "$target"
+          runHook postCheck
+        '';
+    };
+
   # writePerl takes a name an attributeset with libraries and some perl sourcecode and
   # returns an executable
   #
