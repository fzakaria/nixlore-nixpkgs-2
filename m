From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix inline-r problem
Date: Sun, 04 Oct 2020 15:20:36 +0000
Message-ID: <99570.patch.8fb83ec8bc1b@nixpkgs.nixlore.dev>
In-Reply-To: <99570@nixpkgs.nixlore.dev>
References: <99570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99570/commits/8fb83ec8bc1ba619b3e86837db9ceb7aac9d79ac
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 717b240c1cce..95c012366043 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace configure --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib"
+    substituteInPlace configure --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib"
     substituteInPlace configure --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
   '';
 
