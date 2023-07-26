From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] jack2: Remove unnecessary buildInputs
Date: Wed, 26 Jul 2023 06:07:39 +0000
Message-ID: <245492.patch.7d4c9c152012@nixpkgs.nixlore.dev>
In-Reply-To: <245492@nixpkgs.nixlore.dev>
References: <245492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245492/commits/7d4c9c1520127ca7ea35777a87a312579f2bc991
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 1f415091d2c1..4d866182c868 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch2, pkg-config, python3Packages, makeWrapper
-, libsamplerate, libsndfile, readline, eigen, celt
+, libsamplerate, eigen, celt
 , wafHook
 , gitUpdater
 # Darwin Dependencies
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [ pkg-config python makeWrapper wafHook ];
-  buildInputs = [ libsamplerate libsndfile readline eigen celt
+  buildInputs = [ libsamplerate eigen celt
     optDbus optPythonDBus optLibffado optAlsaLib optLibopus
   ] ++ lib.optionals stdenv.isDarwin [
     aften AudioUnit CoreAudio Accelerate libobjc
@@ -56,9 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = ''
-    patchShebangs --build svnversion_regenerate.sh
-  '';
+  dontAddWafCrossFlags = true;
 
   wafConfigureFlags = [
     "--classic"
