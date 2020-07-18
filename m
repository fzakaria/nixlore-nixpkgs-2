From: "Robin Palotai" <palotai.robin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Separate fetch target in buildBazelPackage + fixup.
Date: Sat, 18 Jul 2020 21:34:09 +0000
Message-ID: <93443.patch.6be8191ba2d2@nixpkgs.nixlore.dev>
In-Reply-To: <93443@nixpkgs.nixlore.dev>
References: <93443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93443/commits/6be8191ba2d2d092a98883b5bebc72738bc62058
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate fetch target is useful to build a dependency set over the full
workspace, to be shared between multiple build target invocations.

Shebang patching is needed for sandboxed builds to succeed.

Plus moving an &&-ed test command to if-based, so it doesn't fail if the
test condition fails.
---
 .../build-bazel-package/default.nix           | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
index bbcbc4e2e11d..ab37740eda22 100644
--- a/pkgs/build-support/build-bazel-package/default.nix
+++ b/pkgs/build-support/build-bazel-package/default.nix
@@ -15,6 +15,11 @@ args@{
 , bazelBuildFlags ? []
 , bazelFetchFlags ? []
 , bazelTarget
+
+# fetchTarget defaults to bazelTarget, however fetchTarget might want to be
+# broader (even "//..."), so it can be shared between the build of multiple
+# targets.
+, fetchTarget ? null
 , buildAttrs
 , fetchAttrs
 
@@ -37,6 +42,9 @@ args@{
 # Debian-specific /usr/share/java paths, but doesn't in the configured build).
 , fetchConfigured ? false
 
+# If true, shebangs will be patched in the fetched files before they are put
+# into the output archive.  This is needed for sandboxed builds.
+, fixupFetch ? false
 , ...
 }:
 
@@ -50,7 +58,9 @@ in stdenv.mkDerivation (fBuildAttrs // {
 
   deps = stdenv.mkDerivation (fFetchAttrs // {
     name = "${name}-deps.tar.gz";
-    inherit bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
+    inherit bazelFlags bazelBuildFlags bazelFetchFlags;
+
+    fetchTarget = if fetchTarget == null then bazelTarget else fetchTarget;
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
@@ -90,7 +100,7 @@ in stdenv.mkDerivation (fBuildAttrs // {
         --loading_phase_threads=1 \
         $bazelFlags \
         $bazelFetchFlags \
-        $bazelTarget
+        $fetchTarget
 
       runHook postBuild
     '';
@@ -120,7 +130,10 @@ in stdenv.mkDerivation (fBuildAttrs // {
       find $bazelOut/external -maxdepth 1 -type l | while read symlink; do
         name="$(basename "$symlink")"
         rm "$symlink"
-        test -f "$bazelOut/external/@$name.marker" && rm "$bazelOut/external/@$name.marker"
+        if [ -f "$bazelOut/external/@$name.marker" ]
+        then
+          rm "$bazelOut/external/@$name.marker"
+        fi
       done
 
       # Patching symlinks to remove build directory reference
@@ -132,6 +145,8 @@ in stdenv.mkDerivation (fBuildAttrs // {
 
       echo '${bazel.name}' > $bazelOut/external/.nix-bazel-version
 
+      ${if fixupFetch then "patchShebangs $bazelOut" else ""}
+
       (cd $bazelOut/ && tar czf $out --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner external/)
 
       runHook postInstall
