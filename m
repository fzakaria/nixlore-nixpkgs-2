From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Sat, 12 Aug 2023 20:31:42 +0000
Message-ID: <248777.patch.d261893d0f24@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777/commits/d261893d0f242258f7a0f9cdc058e1f3bfdb47fe
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix   |  3 +++
 .../libraries/glibc/nix-ld-so-cache.patch     | 25 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/nix-ld-so-cache.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index f98c0eb1c348..4d5905d8e380 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -95,6 +95,9 @@ stdenv.mkDerivation ({
         See https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1233802991 for context.
       */
       ./reenable_DT_HASH.patch
+
+      /* Add a NIX_LD_SO_CACHE environment variable */
+      ./nix-ld-so-cache.patch
     ]
     ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
     ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch;
diff --git a/pkgs/development/libraries/glibc/nix-ld-so-cache.patch b/pkgs/development/libraries/glibc/nix-ld-so-cache.patch
new file mode 100644
index 000000000000..ce183ea77d3b
--- /dev/null
+++ b/pkgs/development/libraries/glibc/nix-ld-so-cache.patch
@@ -0,0 +1,25 @@
+diff --git a/elf/dl-cache.c b/elf/dl-cache.c
+index 804bf232..fda973a3 100644
+--- a/elf/dl-cache.c
++++ b/elf/dl-cache.c
+@@ -401,14 +401,18 @@ _dl_cache_libcmp (const char *p1, const char *p2)
+ char *
+ _dl_load_cache_lookup (const char *name)
+ {
++  const char *ld_so_cache = getenv ("NIX_LD_SO_CACHE");
++  if (ld_so_cache == NULL)
++    ld_so_cache = LD_SO_CACHE;
++
+   /* Print a message if the loading of libs is traced.  */
+   if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
+-    _dl_debug_printf (" search cache=%s\n", LD_SO_CACHE);
++    _dl_debug_printf (" search cache=%s\n", ld_so_cache);
+ 
+   if (cache == NULL)
+     {
+       /* Read the contents of the file.  */
+-      void *file = _dl_sysdep_read_whole_file (LD_SO_CACHE, &cachesize,
++      void *file = _dl_sysdep_read_whole_file (ld_so_cache, &cachesize,
+ 					       PROT_READ);
+ 
+       /* We can handle three different cache file formats here:
