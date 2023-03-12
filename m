From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] pjsip: format shell scripts
Date: Sun, 12 Mar 2023 19:41:32 +0000
Message-ID: <220884.patch.9efbe6bceda9@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/9efbe6bceda91b8380785747b32228225a22ee4e
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 7e957c8fdfc9..da84185c4a4f 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -84,8 +84,7 @@ stdenv.mkDerivation rec {
     # First, find all libraries (and their symlinks) in our outputs to define
     # the install_name_tool -change arguments we should pass.
     readarray -t libraries < <(
-      for outputName in $(getAllOutputNames)
-      do
+      for outputName in $(getAllOutputNames); do
         find "''${!outputName}" \( -name '*.dylib*' -o -name '*.so*' \)
       done
     )
@@ -93,18 +92,15 @@ stdenv.mkDerivation rec {
     # Determine the install_name_tool -change arguments that are going to be
     # applied to all libraries.
     change_args=()
-    for lib in "''${libraries[@]}"
-    do
+    for lib in "''${libraries[@]}"; do
       lib_name="$(basename $lib)"
       change_args+=(-change ../lib/$lib_name $lib)
       change_args+=(-change ../../lib/$lib_name $lib)
     done
 
     # Rewrite id and library refences for all non-symlinked libraries.
-    for lib in "''${libraries[@]}"
-    do
-      if [ -f "$lib" ]
-      then
+    for lib in "''${libraries[@]}"; do
+      if [ -f "$lib" ]; then
         install_name_tool -id $lib "''${change_args[@]}" $lib
       fi
     done
