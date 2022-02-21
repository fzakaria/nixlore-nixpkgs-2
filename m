From: "Matthew Wakefield" <wakefield@wehi.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minimap2: enable aarch64 builds
Date: Mon, 21 Feb 2022 06:11:56 +0000
Message-ID: <161169.patch.281dd5436075@nixpkgs.nixlore.dev>
In-Reply-To: <161169@nixpkgs.nixlore.dev>
References: <161169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161169/commits/281dd5436075357b2ede3281c3e575859032a10f
X-GitHub-Login: genomematt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/minimap2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/minimap2/default.nix b/pkgs/applications/science/biology/minimap2/default.nix
index bba8a02b76e3..78b218e2f4d4 100644
--- a/pkgs/applications/science/biology/minimap2/default.nix
+++ b/pkgs/applications/science/biology/minimap2/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ zlib ];
+  
+  makeFlags = lib.optional stdenv.isAarch64 [ "arm_neon=1" "aarch64=1" ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -25,7 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://lh3.github.io/minimap2";
     license = licenses.mit;
     platforms = platforms.all;
-    badPlatforms = platforms.aarch64;
     maintainers = [ maintainers.arcadio ];
   };
 }
