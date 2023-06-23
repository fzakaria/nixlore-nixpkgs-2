From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fallout2-ce: refactor patch substitute calls
Date: Fri, 23 Jun 2023 19:56:48 +0000
Message-ID: <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
In-Reply-To: <239451@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451/commits/8f17339e99707f147eee2cbdc45fa300b2123bad
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fallout2-ce/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
index 72da803e641f..b3808dccc898 100644
--- a/pkgs/games/fallout2-ce/default.nix
+++ b/pkgs/games/fallout2-ce/default.nix
@@ -24,9 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeBuildType = "RelWithDebInfo";
 
   postPatch = ''
-    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "FetchContent_Populate" "#FetchContent_Populate"
-    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include"
-    substituteInPlace third_party/fpattern/CMakeLists.txt --replace "$/nix/" "/nix/"
+    substituteInPlace third_party/fpattern/CMakeLists.txt \
+      --replace "FetchContent_Populate" "#FetchContent_Populate" \
+      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
+      --replace "$/nix/" "/nix/"
   '';
 
   installPhase = ''
