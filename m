From: "Rodney Lorrimar" <dev@rodney.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jack2: Add an updateScript
Date: Wed, 26 Jul 2023 06:07:38 +0000
Message-ID: <245492.patch.8c104e93df03@nixpkgs.nixlore.dev>
In-Reply-To: <245492@nixpkgs.nixlore.dev>
References: <245492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245492/commits/8c104e93df03c15dddf51ede819ac169fabc98c0
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index d13c9315b3c3..1f415091d2c1 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch2, pkg-config, python3Packages, makeWrapper
 , libsamplerate, libsndfile, readline, eigen, celt
 , wafHook
+, gitUpdater
 # Darwin Dependencies
 , aften, AudioUnit, CoreAudio, libobjc, Accelerate
 
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "$out/include" "$dev/include"
   '';
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = with lib; {
