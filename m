From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timescaledb: Move unfree library to separate package timescaledb-tsl
Date: Wed, 11 Nov 2020 22:27:59 +0000
Message-ID: <103507.patch.c33389b51c2a@nixpkgs.nixlore.dev>
In-Reply-To: <103507@nixpkgs.nixlore.dev>
References: <103507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103507/commits/c33389b51c2a173e8dfba7dec55c57abd7460c7c
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timescaledb has had the wrong license.  It should have been unfree.

Timescaledb can build in 'apache-licensed-code-only' mode to get
apache-licensed build artifacts.  But the nixpkgs build before this commit
has been building the unfree code and labeling it as apache-licensed.

This commit fixes the situation by
  * Renaming "timescaledb" to "timescaledb-tsl" and fixing its license.
  * Changing "timescaledb" to be the free (Apache-licensed) build, which
    I think is what most users want.

I.e., if this commit breaks you, switch from "timescaledb" to
"timescaledb-tsl" and update your allowUnfreePredicate to allow it.

A timescaledb nixos test has been added to verify that the core timescaledb
functionality — the PostgreSQL plugin — works with the apache-licensed
free build.
---
 nixos/doc/manual/release-notes/rl-2103.xml      | 6 ++++++
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 7 ++++---
 pkgs/servers/sql/postgresql/packages.nix        | 6 +++++-
 pkgs/top-level/aliases.nix                      | 1 +
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 8c804ce0470d..f0231efa8398 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -235,6 +235,12 @@
      <literal>unbound-control</literal> without passing a custom configuration location.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <package>timescaledb</package>'s non-free <literal>tsl</literal> library has been moved to
+     <package>timescaledb-tsl</package>.  This does not affect the Postgresql extension.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 76619b83c142..9b44d4ea9d85 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake, postgresql, openssl }:
+{ stdenv, fetchFromGitHub, cmake, postgresql, openssl, build-unfree-tsl }:
 
 # # To enable on NixOS:
 # config.services.postgresql = {
@@ -20,7 +20,8 @@ stdenv.mkDerivation rec {
     sha256 = "0w0sl5izwic3j1k94xhky2y4wkd8l18m5hcknj5vqxq3ryhxaszc";
   };
 
-  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" ];
+  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" ]
+    ++ stdenv.lib.optional (!build-unfree-tsl) [ "-DAPACHE_ONLY=1" ];
 
   # Fix the install phase which tries to install into the pgsql extension dir,
   # and cannot be manually overridden. This is rather fragile but works OK.
@@ -41,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://www.timescale.com/";
     maintainers = with maintainers; [ volth marsam ];
     platforms   = postgresql.meta.platforms;
-    license     = licenses.asl20;
+    license = if build-unfree-tsl then licenses.unfree else licenses.asl20;
   };
 }
diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index d45c2d37c8db..e2b2a3bfba39 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -51,7 +51,11 @@ self: super: {
 
     temporal_tables = super.callPackage ./ext/temporal_tables.nix { };
 
-    timescaledb = super.callPackage ./ext/timescaledb.nix { };
+    timescaledb =
+      super.callPackage ./ext/timescaledb.nix { build-unfree-tsl = false; };
+
+    timescaledb-tsl =
+      super.callPackage ./ext/timescaledb.nix { build-unfree-tsl = true; };
 
     tsearch_extras = super.callPackage ./ext/tsearch_extras.nix { };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8228f457012..80fc20ee790a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -447,6 +447,7 @@ mapAliases ({
   pgtap = postgresqlPackages.pgtap;
   plv8 = postgresqlPackages.plv8;
   timescaledb = postgresqlPackages.timescaledb;
+  timescaledb-tsl = postgresqlPackages.timescaledb-tsl;
   tsearch_extras = postgresqlPackages.tsearch_extras;
   cstore_fdw = postgresqlPackages.cstore_fdw;
   pg_hll = postgresqlPackages.pg_hll;
