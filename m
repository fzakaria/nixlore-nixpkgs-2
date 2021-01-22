From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ammonite: Add installCheckPhase
Date: Fri, 22 Jan 2021 17:38:44 +0000
Message-ID: <110517.patch.01c7adc8731c@nixpkgs.nixlore.dev>
In-Reply-To: <110517@nixpkgs.nixlore.dev>
References: <110517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110517/commits/01c7adc8731ce607933fcadcd9758603549a6f18
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index eb827882b752..328f6853658a 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, jre, nixosTests, writeScript, common-updater-scripts, git
-, nixfmt, nix, coreutils, gnused, disableRemoteLogging ? true }:
+, nixfmt, nix, coreutils, gnused, util-linux, ncurses, disableRemoteLogging ? true }:
 
 with lib;
 
@@ -17,7 +17,7 @@ let
         inherit sha256;
       };
 
-      phases = "installPhase";
+      dontUnpack = true;
 
       installPhase = ''
         install -Dm755 $src $out/bin/amm
@@ -27,6 +27,17 @@ let
         sed -i '1i #!/bin/sh' $out/bin/amm
       '';
 
+      doInstallCheck = true;
+      installCheckPhase = ''
+        PATH="${ncurses}/bin:$PATH"
+
+        welcome="$(echo 'exit' | ${util-linux}/bin/script --command $out/bin/amm)"
+        javaVersion="$(${jre}/bin/java -version 2>&1 | head -1 | awk '{print $3}' | tr -d '\\"')"
+
+        grep 'Welcome to the Ammonite Repl ${version}' <<< "''${welcome}"
+        grep "''${javaVersion}" <<< "''${welcome}"
+      '';
+
       passthru = {
         tests = { inherit (nixosTests) ammonite; };
 
