From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] guile-ssh: remove extension patches
Date: Thu, 21 Sep 2023 17:19:45 +0000
Message-ID: <256541.patch.d4cbc62e0397@nixpkgs.nixlore.dev>
In-Reply-To: <256541@nixpkgs.nixlore.dev>
References: <256541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256541/commits/d4cbc62e039727224275f12b2af6ec790c46d489
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs have properly initialized search paths for Guile extensions now
(at least for Guile 3.0.6 and above) so no need to patch the scheme.
---
 pkgs/development/guile-modules/guile-ssh/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
index 70bac6c05ad8..531a0477377a 100644
--- a/pkgs/development/guile-modules/guile-ssh/default.nix
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -21,12 +21,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-P29U88QrCjoyl/wdTPZbiMoykd/v6ul6CW/IJn9UAyw=";
   };
 
-  postFixup = ''
-    for f in $out/${guile.siteDir}/ssh/**.scm; do \
-      substituteInPlace $f \
-        --replace "libguile-ssh" "$out/lib/libguile-ssh"; \
-    done
-  '';
   patches = [
     (fetchpatch {
       url = "https://github.com/artyom-poptsov/guile-ssh/pull/31.patch";
