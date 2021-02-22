From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] ammonite: use makeWrapper
Date: Mon, 22 Feb 2021 01:08:25 +0000
Message-ID: <113967.patch.d2b46ff65c32@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/d2b46ff65c32db80324343bb7343e58b4529f79e
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 253cda64be98..224b49c58fab 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, zip, fetchFromGitHub, writeText, writeScript, fetchurl, ncurses, coreutils, bash, jre, gnused, disableRemoteLogging ? true }:
+{ lib, stdenv, buildPackages, zip, fetchFromGitHub, makeWrapper, writeText, writeScript, fetchurl, ncurses, coreutils, bash, jre, gnused, disableRemoteLogging ? true }:
 
 let
   # fetchurl enriched with artifact info in passthru parsed out of the url
@@ -52,7 +52,7 @@ let
         sha256 = "06afx4gp5gwm8j9a6whj6h67rf00krn5vwp3xs0dzcpdhybjq2qh";
       };
 
-      nativeBuildInputs = [ zip gnused scala ];
+      nativeBuildInputs = [ zip gnused scala makeWrapper ];
       postPatch = ''
         substituteInPlace terminal/src/main/scala/ammonite/terminal/Utils.scala \
           --replace '"/usr/bin/tput"'                                 '"${ncurses}/bin/tput"'   \
@@ -86,10 +86,8 @@ let
           CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}$out/share/java/$jarname
         done
 
-        mkdir $out/bin
-        echo "#!${bash}/bin/bash"                                                                                                    > $out/bin/amm
-        echo "${jre}/bin/java -cp $CLASSPATH ammonite.Main ${lib.optionalString (disableRemoteLogging) " --no-remote-logging"} \"\$@\"" >> $out/bin/amm
-        chmod +x $out/bin/amm
+        makeWrapper "${jre}/bin/java" $out/bin/amm \
+          --add-flags "-cp $CLASSPATH ammonite.Main ${lib.optionalString (disableRemoteLogging) " --no-remote-logging"}"
       '';
 
       meta = {
