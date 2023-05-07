From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 01:04:26 +0000
Message-ID: <230429.patch.9b726e9ceedd@nixpkgs.nixlore.dev>
In-Reply-To: <230429@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429/commits/9b726e9ceedd74d4b51f16d3c96fabe464c00b94
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #230278
---
 pkgs/development/libraries/gegl/default.nix   |  4 +++
 .../libraries/gegl/reproducibility_fix.patch  | 26 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/gegl/reproducibility_fix.patch

diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index bd4aea3210f2..857fa8f176c9 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
     sha256 = "CkzbQWNeQGoISc0NPwPK99l8q4qhPShwfVMtAInVYSY=";
   };
 
+  patches = [
+    ./reproducibility_fix.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
diff --git a/pkgs/development/libraries/gegl/reproducibility_fix.patch b/pkgs/development/libraries/gegl/reproducibility_fix.patch
new file mode 100644
index 000000000000..e4bb221ea587
--- /dev/null
+++ b/pkgs/development/libraries/gegl/reproducibility_fix.patch
@@ -0,0 +1,26 @@
+--- a/gegl/gegl-config.c	2023-03-26 14:19:28.000000000 +0100
++++ b/gegl/gegl-config.c	2023-05-07 13:18:51.971220727 +0100
+@@ -322,13 +322,7 @@
+     mem_available = (uint64_t) sysconf (_SC_AVPHYS_PAGES) * sysconf (_SC_PAGESIZE);
+ #endif
+ 
+-    default_tile_cache_size = mem_total;
+-    if (default_tile_cache_size > mem_available)
+-    {
+-      default_tile_cache_size = mem_available;
+-    }
+-    if (default_tile_cache_size < mem_min)
+-      default_tile_cache_size = mem_min;
++    default_tile_cache_size = 1024 * 1024 * 1024;
+ 
+   g_object_class_install_property (gobject_class, PROP_TILE_CACHE_SIZE,
+                                    g_param_spec_uint64 ("tile-cache-size",
+@@ -380,7 +374,7 @@
+                                                      "Number of threads",
+                                                      "Number of concurrent evaluation threads",
+                                                      0, GEGL_MAX_THREADS,
+-                                                     _gegl_threads,
++                                                     1,
+                                                      G_PARAM_READWRITE |
+                                                      G_PARAM_STATIC_STRINGS |
+                                                      G_PARAM_CONSTRUCT));
