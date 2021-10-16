From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] openvg-headers: lint nix TODO rebase fixup c019b5a
Date: Sat, 16 Oct 2021 14:45:29 +0000
Message-ID: <141883.patch.37741fd65c1e@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/37741fd65c1eb746c43c8c456af8399931b6114b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvg-headers/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openvg-headers/default.nix b/pkgs/development/libraries/openvg-headers/default.nix
index 604e332841f7..8f3783df50a3 100644
--- a/pkgs/development/libraries/openvg-headers/default.nix
+++ b/pkgs/development/libraries/openvg-headers/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv, fetchFromGitHub }:
+
 stdenv.mkDerivation rec {
   pname = "openvg-headers";
   version = "1.1";
@@ -10,11 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "5GTrTvQshyRB0w0sEuKDJjiDnWHswudNMb4XPGBVS6E=";
   };
 
-  buildPhase = ":";
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/include/VG
-    cp ${src}/api/1.1/* $out/include/VG
+    cp ${src}/api/${version}/* $out/include/VG
   '';
 
   meta = with lib; {
