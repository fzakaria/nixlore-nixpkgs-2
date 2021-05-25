From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-merge: Allow disabling libredirect
Date: Tue, 25 May 2021 05:08:22 +0000
Message-ID: <124334.patch.9ddccfdb90bf@nixpkgs.nixlore.dev>
In-Reply-To: <124334@nixpkgs.nixlore.dev>
References: <124334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124334/commits/9ddccfdb90bfd5e75967e0ae3abf63580fd33e89
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using Sublime on systems with software linked against a different libc version,
the programs executed as child processes tend to crash.

This is especially annoying when using SM on Ubuntu since git fails to start,
preventing any interactive actions from succeeding.

Until https://github.com/NixOS/nixpkgs/issues/73077 is fixed,
let’s add an option for disabling the feature for people who do not intend to edit
files of different users.
---
 .../version-management/sublime-merge/common.nix    | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index e6c83eb55d8c..076e5cf2cbc9 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -1,7 +1,7 @@
 { buildVersion, sha256, dev ? false }:
 
 { fetchurl, lib, stdenv, xorg, glib, libGL, glibcLocales, gtk3, cairo, pango, libredirect, makeWrapper, wrapGAppsHook
-, pkexecPath ? "/run/wrappers/bin/pkexec"
+, redirectPkexec ? true, pkexecPath ? "/run/wrappers/bin/pkexec"
 , writeScript, common-updater-scripts, curl, gnugrep, coreutils
 }:
 
@@ -62,11 +62,15 @@ in let
     dontWrapGApps = true; # non-standard location, need to wrap the executables manually
 
     postFixup = ''
-      wrapProgram $out/${primaryBinary} \
-        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
-        --set LOCALE_ARCHIVE "${glibcLocales.out}/lib/locale/locale-archive" \
+      wrapperArgs=(
+        ${lib.optionalString redirectPkexec ''
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so"
+          --set NIX_REDIRECTS "${builtins.concatStringsSep ":" redirects}"
+        ''}
+        --set LOCALE_ARCHIVE "${glibcLocales.out}/lib/locale/locale-archive"
         "''${gappsWrapperArgs[@]}"
+      )
+      wrapProgram $out/${primaryBinary} "''${wrapperArgs[@]}"
 
       # We need to replace the ssh-askpass-sublime executable because the default one
       # will not function properly, in order to work it needs to pass an argv[0] to
