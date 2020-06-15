From: "Tom Payne" <tom@tompayne.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpp: fix python2 replace command and add python3 replace command, required since fpp swapped to use python3 by default
Date: Mon, 15 Jun 2020 13:48:17 +0000
Message-ID: <90485.patch.f0d2dd76823f@nixpkgs.nixlore.dev>
In-Reply-To: <90485@nixpkgs.nixlore.dev>
References: <90485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90485/commits/f0d2dd76823f92adf786ad6acdcb2765777feb99
X-GitHub-Login: tapayne88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fpp/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fpp/default.nix b/pkgs/tools/misc/fpp/default.nix
index 7f68a14c5aa2..0df51aa7f712 100644
--- a/pkgs/tools/misc/fpp/default.nix
+++ b/pkgs/tools/misc/fpp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, python3 }:
+{ stdenv, fetchFromGitHub, python2, python3 }:
 
 stdenv.mkDerivation rec {
   pname = "fpp";
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    substituteInPlace fpp --replace 'PYTHONCMD="python"' 'PYTHONCMD="${python3.interpreter}"'
+    substituteInPlace fpp --replace 'PYTHONCMD="python2"' 'PYTHONCMD="${python2.interpreter}"'
+    substituteInPlace fpp --replace 'PYTHONCMD="python3"' 'PYTHONCMD="${python3.interpreter}"'
   '';
 
   installPhase = ''
