From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: improve build phases output
Date: Mon, 25 Sep 2023 08:59:17 +0000
Message-ID: <257229.patch.288756e6017c@nixpkgs.nixlore.dev>
In-Reply-To: <257229@nixpkgs.nixlore.dev>
References: <257229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257229/commits/288756e6017c9e036e2f11863cff6a8c5d03680f
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 65b77d389926..c6b0d37329a9 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1547,13 +1547,15 @@ genericBuild() {
             configurePhase ${preBuildPhases[*]:-} buildPhase checkPhase \
             ${preInstallPhases[*]:-} installPhase ${preFixupPhases[*]:-} fixupPhase installCheckPhase \
             ${preDistPhases[*]:-} distPhase ${postPhases[*]:-}";
-        echo "phases: $phases" | tr -s ' '
     fi
 
     # The use of ${phases[*]} gives the correct behavior both with and
     # without structured attrs.  This relies on the fact that each
     # phase name is space-free, which it must be because it's the name
     # of either a shell variable or a shell function.
+
+    # Detect active phases
+    local activePhases=()
     for curPhase in ${phases[*]}; do
         if [[ "$curPhase" = unpackPhase && -n "${dontUnpack:-}" ]]; then continue; fi
         if [[ "$curPhase" = patchPhase && -n "${dontPatch:-}" ]]; then continue; fi
@@ -1569,6 +1571,13 @@ genericBuild() {
             echo "@nix { \"action\": \"setPhase\", \"phase\": \"$curPhase\" }" >&"$NIX_LOG_FD"
         fi
 
+        activePhases+=("$curPhase")
+    done
+
+    # Execute active phases
+    echo "phases: ${activePhases[*]}"
+
+    for curPhase in ${activePhases[*]}; do
         showPhaseHeader "$curPhase"
         dumpVars
 
