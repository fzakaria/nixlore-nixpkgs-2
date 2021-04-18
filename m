From: =?utf-8?q?Humberto_Rond=C3=B3n?= <46423646+Antkibo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update license and change patchPhase to postPatch
Date: Sun, 18 Apr 2021 21:08:58 +0000
Message-ID: <119829.patch.21de33aaddcd@nixpkgs.nixlore.dev>
In-Reply-To: <119829@nixpkgs.nixlore.dev>
References: <119829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119829/commits/21de33aaddcd87b77cea1cdd0f4c069b549aae88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eternity-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/eternity-engine/default.nix b/pkgs/games/eternity-engine/default.nix
index 5fd95bc8c4a1..d92d75e12e8b 100644
--- a/pkgs/games/eternity-engine/default.nix
+++ b/pkgs/games/eternity-engine/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake makeWrapper ];
   buildInputs = [ libGL SDL2 SDL2_mixer SDL2_net ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace ./source/hal/i_directory.cpp \
       --replace "/usr/local/share/eternity/base" "$out/share/eternity/base" \
       --replace "/usr/share/eternity/base" "$out/share/eternity/base"
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://doomworld.com/eternity";
     description = "New school Doom port by James Haley";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ MP2E ];
   };
