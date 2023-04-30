From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] or-tools: remove dev output
Date: Sun, 30 Apr 2023 16:55:00 +0000
Message-ID: <229148.patch.ad454c1708cc@nixpkgs.nixlore.dev>
In-Reply-To: <229148@nixpkgs.nixlore.dev>
References: <229148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229148/commits/ad454c1708cc2bb2ac82fbeb6af5210c8411d3c2
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or-tools has buggy CMake scripts that don't pick up on the proper install
locations. This needs to fixed upstream, but I don't have time to do this right
now. Removing the dev output will cause cross-compiled builds to have build
platform contamination due to propagated native protobuf.
---
 pkgs/development/libraries/science/math/or-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
index 6d23008b6922..92588307ca57 100644
--- a/pkgs/development/libraries/science/math/or-tools/default.nix
+++ b/pkgs/development/libraries/science/math/or-tools/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
     pip install --prefix="$python" python/
   '';
 
-  outputs = [ "out" "dev" "python" ];
+  outputs = [ "out" "python" ];
 
   meta = with lib; {
     homepage = "https://github.com/google/or-tools";
