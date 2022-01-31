From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-interactive: drop in favor of enabling readline support by default
Date: Mon, 31 Jan 2022 11:03:04 +0000
Message-ID: <157506.patch.589f552d0a9f@nixpkgs.nixlore.dev>
In-Reply-To: <157506@nixpkgs.nixlore.dev>
References: <157506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157506/commits/589f552d0a9f663661e262c241e8de9203f70da7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using sqlite3 repl without readline support backspace does not work in certain situations.
Also arrow keys to navigate and move in history do not work and print the escape sequences.
It is not obvious why this happens and that you need to use sqlite-interactive instead.
So dropping the option all together to make the repl easier to use.
---
 pkgs/development/libraries/sqlite/default.nix | 6 +++---
 pkgs/top-level/aliases.nix                    | 1 +
 pkgs/top-level/all-packages.nix               | 2 --
 3 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 6704d894f5a2..3a84705bac6e 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, zlib, interactive ? false, readline, ncurses
+{ lib, stdenv, fetchurl, zlib, readline, ncurses
 , python3Packages
 , enableDeserialize ? false
 }:
@@ -23,14 +23,14 @@ stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" ];
   separateDebugInfo = stdenv.isLinux;
 
-  buildInputs = [ zlib ] ++ optionals interactive [ readline ncurses ];
+  buildInputs = [ zlib readline ncurses ];
 
   # required for aarch64 but applied for all arches for simplicity
   preConfigure = ''
     patchShebangs configure
   '';
 
-  configureFlags = [ "--enable-threadsafe" ] ++ optional interactive "--enable-readline";
+  configureFlags = [ "--enable-threadsafe" "--enable-readline" ];
 
   NIX_CFLAGS_COMPILE = toString ([
     "-DSQLITE_ENABLE_COLUMN_METADATA"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 499243a92d73..de3efad05a1f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1064,6 +1064,7 @@ guile-gnome = throw "guile-gnome has been removed"; # Added 2022-01-16
   smbclient = samba; # Added 2018-04-25
   smugline = throw "smugline has been removed from nixpkgs, as it's unmaintained and depends on deprecated libraries."; # Added 2020-11-04
   solr_8 = solr; # Added 2021-01-30
+  sqlite-interactive = sqlite.bin; # Added 2022-01-31
 
   # Added 2020-02-10
   sourceHanSansPackages = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbb6be6c25b6..85d1dc939ebc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20163,8 +20163,6 @@ with pkgs;
 
   sqlitecpp = callPackage ../development/libraries/sqlitecpp { };
 
-  sqlite-interactive = appendToName "interactive" (sqlite.override { interactive = true; }).bin;
-
   sqlite-jdbc = callPackage ../servers/sql/sqlite/jdbc { };
 
   sqlite-replication = sqlite.overrideAttrs (oldAttrs: rec {
