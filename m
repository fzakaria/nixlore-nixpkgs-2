From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: Support NIX_DEBUG_INFO_DIRS
Date: Sun, 16 Apr 2023 19:33:22 +0000
Message-ID: <226517.patch.4fc9bb0d8cfa@nixpkgs.nixlore.dev>
In-Reply-To: <226517@nixpkgs.nixlore.dev>
References: <226517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226517/commits/4fc9bb0d8cfad756eb929acd3be92a7019f8ef97
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow valgrind to obtain line numbers from debug symbols installed using NixOS debug-info module and dwarffs.
---
 .../Support-NIX_DEBUG_INFO_DIRS.patch         | 45 +++++++++++++++++++
 .../tools/analysis/valgrind/default.nix       |  3 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/valgrind/Support-NIX_DEBUG_INFO_DIRS.patch

diff --git a/pkgs/development/tools/analysis/valgrind/Support-NIX_DEBUG_INFO_DIRS.patch b/pkgs/development/tools/analysis/valgrind/Support-NIX_DEBUG_INFO_DIRS.patch
new file mode 100644
index 000000000000..745f91cf6c4a
--- /dev/null
+++ b/pkgs/development/tools/analysis/valgrind/Support-NIX_DEBUG_INFO_DIRS.patch
@@ -0,0 +1,45 @@
+diff --git a/coregrind/m_debuginfo/readelf.c b/coregrind/m_debuginfo/readelf.c
+index ce7b7998d..a8f9273df 100644
+--- a/coregrind/m_debuginfo/readelf.c
++++ b/coregrind/m_debuginfo/readelf.c
+@@ -1514,17 +1514,30 @@ DiImage* find_debug_file( struct _DebugInfo* di,
+    DiImage* dimg      = NULL; /* the img that we found */
+    HChar*   debugpath = NULL; /* where we found it */
+ 
+-   if (buildid != NULL) {
+-      debugpath = ML_(dinfo_zalloc)("di.fdf.1",
+-                                    VG_(strlen)(buildid) + 33);
+-
+-      VG_(sprintf)(debugpath, "/usr/lib/debug/.build-id/%c%c/%s.debug",
+-                   buildid[0], buildid[1], buildid + 2);
++   HChar* debug_dirs_env = VG_(getenv)("NIX_DEBUG_INFO_DIRS");
++   const HChar* debug_dirs_path = debug_dirs_env == NULL ? "/usr/lib/debug" : debug_dirs_env;
++   HChar debug_dirs_path_mut[VG_(strlen)(debug_dirs_path) + 1]; /* copy for strtok_r */
++   VG_(strcpy) (debug_dirs_path_mut, debug_dirs_path);
++   HChar *ssaveptr;
++   HChar *debug_dir;
+ 
+-      dimg = open_debug_file(debugpath, buildid, 0, rel_ok, NULL);
+-      if (!dimg) {
+-         ML_(dinfo_free)(debugpath);
+-         debugpath = NULL;
++   if (buildid != NULL) {
++      for (debug_dir = VG_(strtok_r) (debug_dirs_path_mut, " ", &ssaveptr);
++           debug_dir != NULL;
++           debug_dir = VG_(strtok_r) (NULL, " ", &ssaveptr)) {
++         debugpath = ML_(dinfo_zalloc)("di.fdf.1",
++                                       VG_(strlen)(debug_dir) + VG_(strlen)(buildid) + 19);
++
++         VG_(sprintf)(debugpath, "%s/.build-id/%c%c/%s.debug",
++                      debug_dir, buildid[0], buildid[1], buildid + 2);
++
++         dimg = open_debug_file(debugpath, buildid, 0, rel_ok, NULL);
++         if (!dimg) {
++            ML_(dinfo_free)(debugpath);
++            debugpath = NULL;
++         } else {
++            break;
++         }
+       }
+    }
+ 
diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index 9949ec7ec7c7..dabdacf9cda6 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation rec {
       url = "https://bugsfiles.kde.org/attachment.cgi?id=149174";
       sha256 = "sha256-f1YIFIhWhXYVw3/UNEWewDak2mvbAd3aGzK4B+wTlys=";
     })
+
+    # Support NIX_DEBUG_INFO_DIRS environment variable.
+    ./Support-NIX_DEBUG_INFO_DIRS.patch
   ];
 
   outputs = [ "out" "dev" "man" "doc" ];
