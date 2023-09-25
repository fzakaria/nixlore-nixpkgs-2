From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 08:59:16 +0000
Message-ID: <257229.patch.f63ad709e8f3@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229/commits/f63ad709e8f3ef01765bf3f0911e2733c1f46be2
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* print list of build phases
* improve consistency of phase start and finish message
---
 pkgs/stdenv/generic/setup.sh | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ad9857fc9d61..65b77d389926 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1508,17 +1508,7 @@ distPhase() {
 
 showPhaseHeader() {
     local phase="$1"
-    case "$phase" in
-        unpackPhase) echo "unpacking sources";;
-        patchPhase) echo "patching sources";;
-        configurePhase) echo "configuring";;
-        buildPhase) echo "building";;
-        checkPhase) echo "running tests";;
-        installPhase) echo "installing";;
-        fixupPhase) echo "post-installation fixup";;
-        installCheckPhase) echo "running install tests";;
-        *) echo "$phase";;
-    esac
+        echo "started phase: $phase"
 }
 
 
@@ -1526,13 +1516,12 @@ showPhaseFooter() {
     local phase="$1"
     local startTime="$2"
     local endTime="$3"
-    local delta=$(( endTime - startTime ))
-    (( delta < 30 )) && return
 
+    local delta=$(( endTime - startTime ))
     local H=$((delta/3600))
     local M=$((delta%3600/60))
     local S=$((delta%60))
-    echo -n "$phase completed in "
+    echo -n "finished phase: $phase in "
     (( H > 0 )) && echo -n "$H hours "
     (( M > 0 )) && echo -n "$M minutes "
     echo "$S seconds"
@@ -1558,6 +1547,7 @@ genericBuild() {
             configurePhase ${preBuildPhases[*]:-} buildPhase checkPhase \
             ${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase \
             ${preDistPhases[*]:-} distPhase ${postPhases[*]:-}";
+        echo "phases: $phases" | tr -s ' '
     fi
 
     # The use of ${phases[*]} gives the correct behavior both with and
