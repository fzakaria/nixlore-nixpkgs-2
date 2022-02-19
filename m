From: "Forkk" <contact@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] multimc: use run command to generate symlinks
Date: Sat, 19 Feb 2022 21:56:16 +0000
Message-ID: <160960.patch.308c5054bbce@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960/commits/308c5054bbce40b4409476f1e3a86cbdaeacfc84
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/multimc/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index c1548de3df43..9a9bd239e7b3 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, bash
 , jdk17, jre8
 , buildFHSUserEnv
+, runCommand
 # `extraJVMs` allows the user to specify additional JVMs to be made available
 # in `/opt/jvms`. This is a path MultiMC searches for Java installs, so these
 # will all be presented in the Java "auto-detect" list in MultiMC.
@@ -58,18 +59,13 @@ javaSymlinkPath = "opt/jdks";
 # This works better than pointing MultiMC at a JVM inside the nix store, as
 # doing that may result in said JVM disappearing when the user collects
 # garbage.
-jvmSymlinks = stdenv.mkDerivation rec {
-  name = "multimc-jvm-symlinks";
-  src = null;
-  dontUnpack = true;
-  installPhase = let
-    jvmInstallCmds = builtins.attrValues (builtins.mapAttrs (name: value:
-      "cp -rsHf ${value} $out/${javaSymlinkPath}/${name}"
-    ) jvms);
-  in ''
+jvmSymlinks = runCommand "multimc-jvm-symlinks" {} ''
     mkdir -p $out/${javaSymlinkPath}
   '' + (builtins.concatStringsSep "\n" jvmInstallCmds);
-};
+
+jvmInstallCmds = builtins.attrValues (builtins.mapAttrs (name: value:
+  "cp -rsHf ${value} $out/${javaSymlinkPath}/${name}"
+) jvms);
 in
 buildFHSUserEnv {
   name = "multimc";
