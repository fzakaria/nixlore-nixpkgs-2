From: "rian" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] classicube: remove unnecessary optionalString
Date: Fri, 02 Sep 2022 17:17:46 +0000
Message-ID: <189491.patch.2046a46eeb52@nixpkgs.nixlore.dev>
In-Reply-To: <189491@nixpkgs.nixlore.dev>
References: <189491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189491/commits/2046a46eeb523bbffaedc1e7963a07c135819ee2
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/classicube/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index 8a7af01baa8c..6f39e2e4ed87 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     # to the path of liberation_ttf instead
     substituteInPlace src/Platform_Posix.c \
       --replace '%NIXPKGS_FONT_PATH%' "${font_path}"
-  '' + lib.optionalString enableParallelBuilding ''
     # ClassiCube's Makefile hardcodes JOBS=1 for some reason,
     # even though it works perfectly well multi-threaded.
     substituteInPlace src/Makefile \
