From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Sun, 04 Sep 2022 11:48:45 +0000
Message-ID: <189714.patch.078762d8d63e@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714/commits/078762d8d63e496a6afcb657a39e47ca3c59c975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0ba8d1018233..279b8ae5fe1f 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -251,6 +251,34 @@ printWords() {
     printf '%s ' "$@"
 }
 
+# Array of tuples representing the phases to be sorted
+declare -a phasesToSort=(
+)
+
+# Add two phases with their relative ordering
+addPhase() {
+    local first="$1"
+    local second="$2"
+    export phasesToSort="${phasesToSort:-} $1 $2"
+}
+
+# Add an array of phases that are already relatively ordered.
+addPhases() {
+    phases=("$@")
+    echo "addPhases $phases"
+    for ((i=0; i<${#phases[@]}-1; i+=1)); do
+        addPhase "${phases[i]} ${phases[i+1]}"
+    done
+}
+
+# Topologically sort phases
+sortPhases() {
+    phases=("$@")
+    IFS='
+    '
+    export phases="$(printf "%s\n" "${phases[@]}" | tsort)"
+}
+
 ######################################################################
 # Initialisation.
 
@@ -1361,6 +1389,13 @@ genericBuild() {
             configurePhase ${preBuildPhases:-} buildPhase checkPhase \
             ${preInstallPhases:-} installPhase ${preFixupPhases:-} fixupPhase installCheckPhase \
             ${preDistPhases:-} distPhase ${postPhases:-}";
+        echo "genericBuild Phases: $phases"
+
+        phases_=($phases)
+        addPhases "${phases_[@]}"
+        echo "To sort: $phasesToSort"
+        sortPhases "${phasesToSort[@]}"
+        echo "Sorted: $phases"
     fi
 
     for curPhase in $phases; do
