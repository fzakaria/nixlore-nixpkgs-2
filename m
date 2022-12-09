From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smiley-sans: improve code
Date: Fri, 09 Dec 2022 13:19:18 +0000
Message-ID: <205307.patch.558544c1b479@nixpkgs.nixlore.dev>
In-Reply-To: <205307@nixpkgs.nixlore.dev>
References: <205307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205307/commits/558544c1b479a55975391a9b8e8ae4715ed393a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/smiley-sans/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/smiley-sans/default.nix b/pkgs/data/fonts/smiley-sans/default.nix
index 71dda0b34b2c..3bef9608b46e 100644
--- a/pkgs/data/fonts/smiley-sans/default.nix
+++ b/pkgs/data/fonts/smiley-sans/default.nix
@@ -1,24 +1,20 @@
-{ lib, stdenvNoCC, fetchurl, unzip }:
+{ lib, stdenvNoCC, fetchzip }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "smiley-sans";
   version = "1.0.0";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/atelier-anchor/smiley-sans/releases/download/v${version}/smiley-sans-v${version}.zip";
-    sha256 = "sha256-gpPJuf1Eye5rP6tpaGJEUFnk2Ys0GhSNRUT5HQE2P8E=";
+    sha256 = "sha256-LE0CZkWiXjyuiEk316ABCNQL9n5GID8CipjBIu2o6uk=";
+    stripRoot = false;
   };
 
-  unpackPhase = ''
-    ${unzip}/bin/unzip $src
-  '';
-
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/fonts
     install -Dm644 -t $out/share/fonts/opentype *.otf
     install -Dm644 -t $out/share/fonts/truetype *.ttf
-    install -Dm644 -t $out/share/fonts/smiley-sans *.woff2
+    install -Dm644 -t $out/share/fonts/woff2 *.woff2
     runHook postInstall
   '';
 
