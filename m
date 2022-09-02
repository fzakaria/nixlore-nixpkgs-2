From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] classicube: change directory in preBuild
Date: Fri, 02 Sep 2022 17:17:47 +0000
Message-ID: <189491.patch.df0f1f531a40@nixpkgs.nixlore.dev>
In-Reply-To: <189491@nixpkgs.nixlore.dev>
References: <189491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189491/commits/df0f1f531a40ac48f3ee8f0cfb68a9f4cb809100
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index 6f39e2e4ed87..b2b2ee68ff09 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -59,11 +59,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL2 libGL curl openal liberation_ttf ];
 
-  buildPhase = ''
-    cd 'src'
-    make
-    cd -
-  '';
+  preBuild = "cd src";
+
+  postBuild = "cd -";
 
   installPhase = ''
     mkdir -p "$out/bin"
