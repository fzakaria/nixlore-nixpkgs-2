From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] jove: 4.17.4.9 -> 4.17.5.3
Date: Sun, 09 Jul 2023 23:12:33 +0000
Message-ID: <242545.patch.4a9df4cfc116@nixpkgs.nixlore.dev>
In-Reply-To: <242545@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545/commits/4a9df4cfc1168589031831c955cdddf3500c6539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jove/default.nix | 24 +++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/jove/default.nix b/pkgs/applications/editors/jove/default.nix
index fc8026fb5caf..df7d2b362f25 100644
--- a/pkgs/applications/editors/jove/default.nix
+++ b/pkgs/applications/editors/jove/default.nix
@@ -4,17 +4,18 @@
 , groff
 , makeWrapper
 , ncurses
+, runtimeShell
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jove";
-  version = "4.17.4.9";
+  version = "4.17.5.3";
 
   src = fetchFromGitHub {
     owner = "jonmacs";
     repo = "jove";
     rev = finalAttrs.version;
-    sha256 = "sha256-Lo5S3t4vewkpoihVdxa3yRrEzNWeNLHCZHXiLCxOH5o=";
+    hash = "sha256-ZBq2zCml637p9VgedpOrUn2jSc5L0pthdgRS7YsB3zs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -24,11 +25,20 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
+  postPatch = ''
+    patchShebangs testbuild.sh testmailer.sh teachjove jmake.sh
+    # substituteInPlace paths.h --replace "/bin/sh" "${runtimeShell}"
+  '';
+
   dontConfigure = true;
 
   preBuild = ''
     makeFlagsArray+=(SYSDEFS="-DSYSVR4 -D_XOPEN_SOURCE=500" \
-      TERMCAPLIB=-lncurses JOVEHOME=${placeholder "out"})
+      JTMPDIR=$TMPDIR
+      TERMCAPLIB=-lncurses \
+      SHELL=${runtimeShell} \
+      DFLTSHELL=${runtimeShell} \
+      JOVEHOME=${placeholder "out"})
   '';
 
   postInstall = ''
@@ -36,13 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH ":" "$out/bin"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jonmacs/jove";
     description = "Jonathan's Own Version of Emacs";
     changelog = "https://github.com/jonmacs/jove/releases/tag/${finalAttrs.version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
     # never built on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/jove.x86_64-darwin
     broken = stdenv.isDarwin;
   };
