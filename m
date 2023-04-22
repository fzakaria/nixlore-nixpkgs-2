From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapysdr: fix cross
Date: Sat, 22 Apr 2023 20:05:33 +0000
Message-ID: <227676.patch.f8005e1487c7@nixpkgs.nixlore.dev>
In-Reply-To: <227676@nixpkgs.nixlore.dev>
References: <227676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227676/commits/f8005e1487c7e7ec23ab065a6eb73e4a6416200d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index 59a1e0f59acc..e11e2af401b9 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -6,6 +6,7 @@
 , ncurses, swig2
 , extraPackages ? []
 , testers
+, buildPackages
 }:
 
 let
@@ -51,7 +52,7 @@ in stdenv.mkDerivation (finalAttrs: {
   postFixup = lib.optionalString (lib.length extraPackages != 0) ''
     # Join all plugins via symlinking
     for i in ${toString extraPackages}; do
-      ${lndir}/bin/lndir -silent $i $out
+      ${buildPackages.xorg.lndir}/bin/lndir -silent $i $out
     done
     # Needed for at least the remote plugin server
     for file in $out/bin/*; do
