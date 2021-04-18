From: "Antkibo" <hxd.1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] eternity-engine: 3.42.02 -> 4.02.00
Date: Sun, 18 Apr 2021 21:08:56 +0000
Message-ID: <119829.patch.4306297420a6@nixpkgs.nixlore.dev>
In-Reply-To: <119829@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829/commits/4306297420a64f8070fb6df451f19603c688bcf9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eternity-engine/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
index 421115561055..9ae1e157973e 100644
--- a/pkgs/games/eternity-engine/default.nix
+++ b/pkgs/games/eternity-engine/default.nix
@@ -1,25 +1,25 @@
-{ lib, stdenv, cmake, libGL, SDL, SDL_mixer, SDL_net, fetchFromGitHub, makeWrapper }:
+{ lib, stdenv, cmake, libGL, SDL2, SDL2_mixer, SDL2_net, fetchFromGitHub, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "eternity-engine";
-  version = "3.42.02";
+  version = "4.02.00";
   src = fetchFromGitHub {
     owner = "team-eternity";
     repo = "eternity";
     rev = version;
-    sha256 = "00kpq4k23hjmzjaymw3sdda7mqk8fjq6dzf7fmdal9fm7lfmj41k";
+    fetchSubmodules = true;
+    sha256 = "0dlz7axbiw003bgwk2hl43w8r2bwnxhi042i1xwdiwaja0cpnf5y";
   };
 
   nativeBuildInputs = [ cmake makeWrapper ];
-  buildInputs = [ libGL SDL SDL_mixer SDL_net ];
+  buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
 
-  installPhase = ''
-    install -Dm755 source/eternity $out/lib/eternity/eternity
-    cp -r $src/base $out/lib/eternity/base
-    mkdir $out/bin
-    makeWrapper $out/lib/eternity/eternity $out/bin/eternity
+  patchPhase = ''
+    substituteInPlace ./source/hal/i_directory.cpp \
+      --replace "/usr/local/share/eternity/base" "$out/share/eternity/base" \
+      --replace "/usr/share/eternity/base" "$out/share/eternity/base"
   '';
-
+  
   meta = {
     homepage = "http://doomworld.com/eternity";
     description = "New school Doom port by James Haley";
