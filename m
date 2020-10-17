From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] softmaker-office: add additional programs to PATH
Date: Sat, 17 Oct 2020 06:19:10 +0000
Message-ID: <100805.patch.c342e5a6dc98@nixpkgs.nixlore.dev>
In-Reply-To: <100805@nixpkgs.nixlore.dev>
References: <100805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100805/commits/c342e5a6dc98049b9ae91026fd7801a552057090
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These seem to be needed for the SoftMaker/FreeOffice unlock code. If
they are not added to PATH, startup takes a very long time and reports
many segmentation faults.

Fixes #71228.
---
 pkgs/applications/office/softmaker/generic.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index c7803fa3d1d2..56f3cb74363f 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -7,6 +7,9 @@
   # product unlocking.
 , coreutils, libredirect
 
+  # Extra utilities used by the SoftMaker applications.
+, gnugrep, utillinux, which
+
 , pname, version, edition, suiteName, src, archive
 
 , ...
@@ -59,13 +62,17 @@ in stdenv.mkDerivation {
     # procedure fails. This works around that by rewriting /bin/ls
     # to the proper path.
     #
+    # In addition, it expects some common utilities (which, whereis)
+    # to be in the path.
+    #
     # SoftMaker Office restarts itself upon some operations, such
     # changing the theme and unlocking. Unfortunately, we do not
     # have control over its environment then and it will fail
     # with an error.
-    lsIntercept = ''
+    extraWrapperArgs = ''
       --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS "/bin/ls=${coreutils}/bin/ls"
+      --set NIX_REDIRECTS "/bin/ls=${coreutils}/bin/ls" \
+      --prefix PATH : "${stdenv.lib.makeBinPath [ coreutils gnugrep utillinux which ]}"
     '';
   in ''
     runHook preInstall
@@ -77,11 +84,11 @@ in stdenv.mkDerivation {
     # their resource path.
     mkdir -p $out/bin
     makeWrapper $out/share/${pname}${edition}/planmaker $out/bin/${pname}-planmaker \
-      ${lsIntercept}
+      ${extraWrapperArgs}
     makeWrapper $out/share/${pname}${edition}/presentations $out/bin/${pname}-presentations \
-      ${lsIntercept}
+      ${extraWrapperArgs}
     makeWrapper $out/share/${pname}${edition}/textmaker $out/bin/${pname}-textmaker \
-      ${lsIntercept}
+      ${extraWrapperArgs}
 
     for size in 16 32 48 64 96 128 256 512 1024; do
       mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
