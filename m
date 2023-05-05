From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] qt5.qtbase: omit --host and --build configureFlags
Date: Fri, 05 May 2023 19:10:23 +0000
Message-ID: <230171.patch.5293dad9a702@nixpkgs.nixlore.dev>
In-Reply-To: <230171@nixpkgs.nixlore.dev>
References: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171/commits/5293dad9a70226fd98844d5079461c9dbf011b70
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QT's configure script doesn't understand these, so let's not pass them.
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index d6349849053a..0a15cfdc3123 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -214,6 +214,7 @@ stdenv.mkDerivation (finalAttrs: {
   PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
 
   # TODO Remove obsolete and useless flags once the build will be totally mastered
+  configurePlatforms = [ ];
   configureFlags = [
     "-plugindir $(out)/$(qtPluginPrefix)"
     "-qmldir $(out)/$(qtQmlPrefix)"
