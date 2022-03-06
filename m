From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] adoptopenjdk-bin: update meta.license
Date: Sun, 06 Mar 2022 23:21:50 +0000
Message-ID: <163077.patch.05475394413e@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/05475394413e940a8cab83181820fa4c54251ad8
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpl2Classpath` is deprecated ;
use separate license and exception ids instead
---
 pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix | 2 +-
 pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
index ef3e4b7219e4..ff8b36c306f1 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-darwin-base.nix
@@ -54,7 +54,7 @@ let cpuName = stdenv.hostPlatform.parsed.cpu.name;
   passthru.home = result;
 
   meta = with lib; {
-    license = licenses.gpl2Classpath;
+    license = with licenses; [ gpl2Only /* WITH */ classpath-exception ];
     description = "AdoptOpenJDK, prebuilt OpenJDK binary";
     platforms = [ "x86_64-darwin" ]; # some inherit jre.meta.platforms
     maintainers = with lib.maintainers; [ taku0 ];
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
index 39685131edd3..d05e9df0d6e1 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/adoptopenjdk-bin/jdk-linux-base.nix
@@ -111,7 +111,7 @@ let result = stdenv.mkDerivation rec {
   passthru.home = result;
 
   meta = with lib; {
-    license = licenses.gpl2Classpath;
+    license = with licenses; [ gpl2Only /* WITH */ classpath-exception ];
     description = "AdoptOpenJDK, prebuilt OpenJDK binary";
     platforms = lib.mapAttrsToList (arch: _: arch + "-linux") sourcePerArch; # some inherit jre.meta.platforms
     maintainers = with lib.maintainers; [ taku0 ];
