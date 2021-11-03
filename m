From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpoly: remove unneeded postPatch
Date: Wed, 03 Nov 2021 10:25:56 +0000
Message-ID: <144410.patch.3e93ae5a066d@nixpkgs.nixlore.dev>
In-Reply-To: <144410@nixpkgs.nixlore.dev>
References: <144410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144410/commits/3e93ae5a066d1121c37c84b7e5a8be915b54313e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(fixed upstream by now)
---
 pkgs/applications/science/logic/poly/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/science/logic/poly/default.nix b/pkgs/applications/science/logic/poly/default.nix
index ca2c36442dff..7eff519375f2 100644
--- a/pkgs/applications/science/logic/poly/default.nix
+++ b/pkgs/applications/science/logic/poly/default.nix
@@ -12,13 +12,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-vrYB6RQYShipZ0c0j1KcSTJR1h0rQKAAeJvODMar1GM=";
   };
 
-  # https://github.com/SRI-CSL/libpoly/pull/52
-  postPatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace src/CMakeLists.txt --replace \
-      '"utils/open_memstream.c ''${poly_SOURCES}"' \
-      'utils/open_memstream.c ''${poly_SOURCES}'
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ gmp python3 ];
