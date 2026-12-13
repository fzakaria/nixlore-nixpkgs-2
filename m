From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: Fix build on Darwin
Date: Sun, 13 Dec 2026 09:00:32 +0000
Message-ID: <601750.patch.af749a650d5a@nixpkgs.nixlore.dev>
In-Reply-To: <601750@nixpkgs.nixlore.dev>
References: <601750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601750/commits/af749a650d5a3aee58430c759182130aa75ad7cf
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installation of the recently added info output was incorrectly placed
inside the withX conditional. Since withX is false on Darwin, the info
output was never created and the build failed. Install the info output
unconditionally.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnuplot/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index ca69f1373b2a..c5f54cd38aa5 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -105,8 +105,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
   dontWrapQtApps = true;
 
-  postInstall = lib.optionalString withX ''
-    # binary wrappers don't support --run
+  postInstall = ''
+    make -C docs install-info
+  ''
+  # binary wrappers don't support --run
+  + lib.optionalString withX ''
     wrapProgramShell $out/bin/gnuplot \
        --prefix PATH : '${
          lib.makeBinPath [
@@ -118,8 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
        "''${gappsWrapperArgs[@]}" \
        "''${qtWrapperArgs[@]}" \
        --run '. ${./set-gdfontpath-from-fontconfig.sh}'
-
-    make -C docs install-info
   '';
 
   # When cross-compiling, don't build demos and docs (except info - see above).
