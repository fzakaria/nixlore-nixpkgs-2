From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_beta: init at version 16beta3
Date: Mon, 14 Aug 2023 05:22:27 +0000
Message-ID: <249030.patch.76c3b63f43fb@nixpkgs.nixlore.dev>
In-Reply-To: <249030@nixpkgs.nixlore.dev>
References: <249030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249030/commits/76c3b63f43fbb3b6ab4cd2a012250fd96d805318
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary: For integration and testing purposes, especially for downstream
consumers (Flakes, etc) that rely on testing against various PostgreSQL
versions, it's useful to have a beta version around. An example of this
is PostgREST, which has several people using Nix in order to test the
server against different versions. Testing against beta versions is
currently awkward because there's no way to get them besides patching
and forking Nixpkgs.

There's a related problem here, which is that the APIs needed to create
your *own* postgresql package, with all extensions, are not exposed.
That might be worth doing later on; but for now, it's easy to just track
beta versions and nip the issue in the bud from there.

The intent is that this `beta` package follows the same basic rules as
the Linux prerelease "beta" packages; that is:

- `postgresql_beta` *always* tracks a beta, even if the corresponding
  release is out.
   - That means that once PostgreSQL 16 is released, this expression
     will be out of date until PostgreSQL 17 Beta 1 is released.
- `postgresql_beta` is updated on a provisional basis i.e. it won't
   necessarily get prompt updates or security updates like the other
   expressions.
- It is primarily intended for advanced users to test and integrate
  against, so they might submit issues to various upstream maintainers.

Many thanks to Laurence Isla, who initially made this change as part of
an effort to integrate PostgREST against PostgreSQL 16 Beta 2.

See also: postgrest/postgrest#2865

Co-authored-by: Laurence Isla <lau.isla.c@gmail.com>
Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix              | 11 ++++++++++-
 .../patches/disable-normalize_exec_path.patch        | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  6 +++++-
 3 files changed, 27 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 307c9f5f4e32..93d2bbaf2a44 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -98,7 +98,7 @@ let
       ++ lib.optionals jitSupport [ "--with-llvm" ];
 
     patches = [
-      ./patches/disable-resolve_symlinks.patch
+      (if atLeast "16" then ./patches/disable-normalize_exec_path.patch else ./patches/disable-resolve_symlinks.patch)
       ./patches/less-is-more.patch
       ./patches/hardcode-pgxs-path.patch
       ./patches/specify_pkglibdir_at_runtime.patch
@@ -351,6 +351,15 @@ let
       thisAttr = "postgresql_15";
       inherit self;
     };
+
+    postgresql_beta = self.callPackage generic {
+      version = "16beta3";
+      psqlSchema = "16";
+      hash = "sha256-/89E4nJmL2rEUajW1v+VFxXbZRyNSQfsZZy95Gq9UtM=";
+      this = self.postgresql_beta;
+      thisAttr = "postgresql_beta";
+      inherit self;
+    };
   };
 
 in self:
diff --git a/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch b/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch
new file mode 100644
index 000000000000..3e08ccfda475
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/patches/disable-normalize_exec_path.patch
@@ -0,0 +1,12 @@
+diff --git a/src/common/exec.c b/src/common/exec.c
+index f209b934df..30da457572 100644
+--- a/src/common/exec.c
++++ b/src/common/exec.c
+@@ -238,6 +238,7 @@ find_my_exec(const char *argv0, char *retpath)
+ static int
+ normalize_exec_path(char *path)
+ {
++	return 0;
+ 	/*
+ 	 * We used to do a lot of work ourselves here, but now we just let
+ 	 * realpath(3) do all the heavy lifting.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90db43fe89bf..e85aea39d32e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26917,12 +26917,14 @@ with pkgs;
     postgresql_13
     postgresql_14
     postgresql_15
+    postgresql_beta
 
     postgresql_11_jit
     postgresql_12_jit
     postgresql_13_jit
     postgresql_14_jit
     postgresql_15_jit
+    postgresql_beta_jit
   ;
   postgresql = postgresql_14.override { this = postgresql; };
   postgresql_jit = postgresql_14_jit.override { this = postgresql_jit; };
@@ -26931,13 +26933,15 @@ with pkgs;
   postgresql11Packages = recurseIntoAttrs postgresql_11.pkgs;
   postgresql12Packages = recurseIntoAttrs postgresql_12.pkgs;
   postgresql13Packages = recurseIntoAttrs postgresql_13.pkgs;
+  postgresql14Packages = postgresqlPackages;
   postgresql15Packages = recurseIntoAttrs postgresql_15.pkgs;
+  postgresqlBetaPackages = recurseIntoAttrs postgresql_beta.pkgs;
   postgresql11JitPackages = recurseIntoAttrs postgresql_11_jit.pkgs;
   postgresql12JitPackages = recurseIntoAttrs postgresql_12_jit.pkgs;
   postgresql13JitPackages = recurseIntoAttrs postgresql_13_jit.pkgs;
   postgresql14JitPackages = recurseIntoAttrs postgresql_14_jit.pkgs;
   postgresql15JitPackages = recurseIntoAttrs postgresql_15_jit.pkgs;
-  postgresql14Packages = postgresqlPackages;
+  postgresqlBetaJitPackages = recurseIntoAttrs postgresql_beta_jit.pkgs;
 
   postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
