From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sublime4: Reintroduce libredirect to fix pkexec invocations.
Date: Sun, 23 May 2021 14:38:42 +0000
Message-ID: <124160.patch.012fd624b4f7@nixpkgs.nixlore.dev>
In-Reply-To: <124160@nixpkgs.nixlore.dev>
References: <124160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124160/commits/012fd624b4f72f08baea752f34988cb1927fb7f6
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes that a Sublime instance started by a normal user does not get
the expected `pkexec` prompt when trying to save a root-owned file.

This requires the fix from #124157 to ensure that the redirects
are in effect also for subprocesses.

Previous relevat libredirect discussions are linked from:
https://github.com/NixOS/nixpkgs/pull/124057#pullrequestreview-666212102
---
 pkgs/applications/editors/sublime/4/common.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index de803eb1c894..1c5db6ee492f 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -3,6 +3,8 @@
 { fetchurl, stdenv, lib, xorg, glib, libglvnd, glibcLocales, gtk3, cairo, pango, makeWrapper, wrapGAppsHook
 , writeShellScript, common-updater-scripts, curl
 , openssl, bzip2, bash, unzip, zip
+, libredirect
+, pkexecPath ? "/run/wrappers/bin/pkexec"
 }:
 
 let
@@ -24,6 +26,7 @@ let
   }.${stdenv.hostPlatform.system};
 
   libPath = lib.makeLibraryPath [ xorg.libX11 xorg.libXtst glib libglvnd openssl gtk3 cairo pango ];
+  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ];
 in let
   binaryPackage = stdenv.mkDerivation {
     pname = "${pname}-bin";
@@ -89,10 +92,14 @@ in let
 
     dontWrapGApps = true; # non-standard location, need to wrap the executables manually
 
+    # We use `libredirect` to redirect hardcoded paths in the binary
+    # such as `/usr/bin/pkexec`. `sed`ing those out to e.g. just `pkexec`
+    # is insufficient because Sublime `stat()`s them before execution.
+    # See also: https://github.com/sublimehq/sublime_text/issues/3502
     postFixup = ''
-      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"
-
       wrapProgram $out/${primaryBinary} \
+        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
         --set LOCALE_ARCHIVE "${glibcLocales.out}/lib/locale/locale-archive" \
         "''${gappsWrapperArgs[@]}"
     '';
