From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] carla: do not double-wrap
Date: Fri, 01 Oct 2021 05:26:31 +0000
Message-ID: <140117.patch.e39eb790374e@nixpkgs.nixlore.dev>
In-Reply-To: <140117@nixpkgs.nixlore.dev>
References: <140117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140117/commits/e39eb790374ec88b8ec0cf6d1819ca7a2446d448
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/carla/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index af43e40e2c13..10758272947e 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -45,9 +45,16 @@ stdenv.mkDerivation rec {
   installFlags = [ "PREFIX=$(out)" ];
 
   dontWrapQtApps = true;
+  preFixup = ''
+    buildPythonPath "$out $pythonPath"
+    makeWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+      --prefix PATH : "$program_PATH:${which}/bin"
+      --set PYTHONPATH "$program_PYTHONPATH"
+    )
+  '';
   postFixup = ''
     # Also sets program_PYTHONPATH and program_PATH variables
-    wrapPythonPrograms
     wrapPythonProgramsIn "$out/share/carla/resources" "$out $pythonPath"
 
     find "$out/share/carla" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
@@ -57,14 +64,14 @@ stdenv.mkDerivation rec {
     patchPythonScript "$out/share/carla/carla_database.py"
 
     for program in $out/bin/*; do
-      wrapQtApp "$program" \
-        --prefix PATH : "$program_PATH:${which}/bin" \
+      wrapProgram "$program" \
+        "''${makeWrapperArgs[@]}" \
         --set PYTHONNOUSERSITE true
     done
 
     find "$out/share/carla/resources" -maxdepth 1 -type f -not -name "*.py" -print0 | while read -d "" f; do
-      wrapQtApp "$f" \
-        --prefix PATH : "$program_PATH:${which}/bin" \
+      wrapProgram "$f" \
+        "''${makeWrapperArgs[@]}" \
         --set PYTHONNOUSERSITE true
     done
   '';
