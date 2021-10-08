From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup
Date: Fri, 08 Oct 2021 21:31:58 +0000
Message-ID: <141028.patch.a508b7e872fd@nixpkgs.nixlore.dev>
In-Reply-To: <141028@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028/commits/a508b7e872fd483dadab3d3025f6cc4f8500c050
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lesspipe/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 1ab578f609b3..42e210c5db26 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -1,16 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, substituteAll, perl, file, ncurses, runtimeShell }:
+{ lib, stdenv, fetchFromGitHub, substituteAll, perl, file, ncurses, bash }:
 
 stdenv.mkDerivation rec {
   pname = "lesspipe";
   version = "1.85";
 
   nativeBuildInputs = [ perl ];
-  buildInputs = [ perl ];
-  configurePhase = ''
-    patchShebangs --build configure
-    ./configure --prefix=$out --shell=${runtimeShell} --yes
-  '';
-  buildPhase = "patchShebangs --host .";
+  buildInputs = [ perl bash ];
+  strictDeps = true;
+  preConfigure = "patchShebangs --build configure";
+  configureFlags = [ "--shell=${bash}/bin/bash" "--yes" ];
+  configurePlatforms = [];
+  dontBuild = true;
 
   src = fetchFromGitHub {
     owner = "wofr06";
