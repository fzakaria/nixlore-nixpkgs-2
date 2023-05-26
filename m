From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.sourceSubdirs: init
Date: Fri, 26 May 2023 20:43:18 +0000
Message-ID: <234297.patch.ed73845fa35e@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297/commits/ed73845fa35e14135d0731790693d81b0d34e229
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really useful for using Nix in monorepo layouts, where you
might have a component build that needs access to multiple
subdirectories of the repository.  Compared to settings "srcs", it's
more convenient, because it preserves the relative
structure (including parent directories), and it avoids unnecessary
rebuilds compared to not filtering for subdirectories.
---
 lib/default.nix |  2 +-
 lib/sources.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 8fea4b8ad637..d60aba2f0924 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -119,7 +119,7 @@ let
       hiPrioSet getLicenseFromSpdxId getExe;
     inherit (self.filesystem) pathType pathIsDirectory pathIsRegularFile;
     inherit (self.sources) cleanSourceFilter
-      cleanSource sourceByRegex sourceFilesBySuffices
+      cleanSource sourceByRegex sourceFilesBySuffices sourceSubdirs
       commitIdFromGitRepo cleanSourceWith pathHasContext
       canCleanSource pathIsGitRepo;
     inherit (self.modules) evalModules setDefaultModuleLocation
diff --git a/lib/sources.nix b/lib/sources.nix
index d990777c6fcc..dbcb50183d7d 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -156,6 +156,27 @@ let
       in type == "directory" || lib.any (ext: lib.hasSuffix ext base) exts;
     in cleanSourceWith { inherit filter src; };
 
+  /*
+    Filter a source directory down to only a specified list of
+    subdirectories.
+
+    Type: sourceLike -> [String] -> Source
+
+    Example:
+      sourceSubdirs src [ "host/rootfs" "scripts" ]
+  */
+  sourceSubdirs = src: subdirs: lib.cleanSourceWith {
+    filter = path: _type:
+      lib.any (subdir:
+        let
+          subdir' = lib.path.append (src.origSrc or src) subdir;
+          path' = /. + path;
+        in
+          lib.path.hasPrefix path' subdir' || lib.path.hasPrefix subdir' path'
+      ) subdirs;
+    inherit src;
+  };
+
   pathIsGitRepo = path: (_commitIdFromGitRepoOrError path)?value;
 
   /*
@@ -286,6 +307,7 @@ in {
 
     sourceByRegex
     sourceFilesBySuffices
+    sourceSubdirs
 
     trace
     ;
