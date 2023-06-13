From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shotgun: remove build script workaround
Date: Tue, 13 Jun 2023 16:34:54 +0000
Message-ID: <237587.patch.5a93954d8c8d@nixpkgs.nixlore.dev>
In-Reply-To: <237587@nixpkgs.nixlore.dev>
References: <237587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237587/commits/5a93954d8c8d55fb3362d3d3b32a2ea7bcfaf176
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary as of 2.4.0.

See: https://github.com/neXromancers/shotgun/commit/ba5c70bb20ea1d56c4a5df43d467d107f2c7c418
---
 pkgs/tools/graphics/shotgun/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/graphics/shotgun/default.nix b/pkgs/tools/graphics/shotgun/default.nix
index 8805da7ebe71..d2b030594150 100644
--- a/pkgs/tools/graphics/shotgun/default.nix
+++ b/pkgs/tools/graphics/shotgun/default.nix
@@ -17,11 +17,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ libXrandr libX11 ];
 
-  # build script tries to run git to get the current tag
-  postPatch = ''
-    echo "fn main() {}" > build.rs
-  '';
-
   meta = with lib; {
     description = "Minimal X screenshot utility";
     homepage = "https://github.com/neXromancers/shotgun";
