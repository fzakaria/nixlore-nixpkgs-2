From: "Marcus Geiger" <git013@teufelsgraben.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Timewarrior support included extensions on Nix
Date: Fri, 25 Sep 2020 21:21:14 +0000
Message-ID: <98803.patch.9fe20db16736@nixpkgs.nixlore.dev>
In-Reply-To: <98803@nixpkgs.nixlore.dev>
References: <98803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98803/commits/9fe20db1673652485b13d635b8f3934ee6ce2760
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The included extensions in share/doc/timew/ext are currently not
usable on NixOS because of missing dependency Python3 and un-patched
shebangs. This PR hopes to fix that.
---
 pkgs/applications/misc/timewarrior/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/timewarrior/default.nix b/pkgs/applications/misc/timewarrior/default.nix
index 7b1d3c302b1d..52c698a522f6 100644
--- a/pkgs/applications/misc/timewarrior/default.nix
+++ b/pkgs/applications/misc/timewarrior/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, cmake }:
+{ stdenv, fetchFromGitHub, cmake, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "timewarrior";
@@ -15,6 +15,15 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
+  buildInputs = [ python3 ];
+  postInstall = ''
+    for x in $out/share/doc/timew/ext/*; do
+      chmod +x "$x"
+    done
+  '';
+  patchPhase = ''
+    patchShebangs .
+  '';
 
   meta = with stdenv.lib; {
     description = "A command-line time tracker";
@@ -24,4 +33,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
-
