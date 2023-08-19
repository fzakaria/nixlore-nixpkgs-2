From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] etlegacy: update `cmakeFlags` and change default install directories
Date: Sat, 19 Aug 2023 20:37:01 +0000
Message-ID: <250249.patch.1461c8fdd3e8@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/1461c8fdd3e89a7ebfd37cfadeb123c28285a76a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index 14b711947f10..0b773dc162bc 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -104,19 +104,18 @@ in
       "-DINSTALL_GEOIP=0"
       "-DINSTALL_WOLFADMIN=0"
       "-DFEATURE_AUTOUPDATE=0"
-      "-DINSTALL_DEFAULT_BASEDIR=."
-      "-DINSTALL_DEFAULT_BINDIR=."
-      "-DINSTALL_DEFAULT_MODDIR=."
+      "-DINSTALL_DEFAULT_BASEDIR=${placeholder "out"}/lib/etlegacy"
+      "-DINSTALL_DEFAULT_BINDIR=${placeholder "out"}/bin"
     ];
 
     postInstall = ''
-      ETMAIN=$out/etmain
+      ETMAIN=$out/lib/etlegacy/etmain
       mkdir -p $ETMAIN
       ln -s ${pak0} $ETMAIN/pak0.pk3
       ln -s ${pak1} $ETMAIN/pak1.pk3
       ln -s ${pak2} $ETMAIN/pak2.pk3
-      makeWrapper $out/${mainProgram} $out/bin/${mainProgram} --chdir $out
-      makeWrapper $out/etlded.* $out/bin/etlded --chdir $out
+      makeWrapper $out/bin/etl.* $out/bin/etl
+      makeWrapper $out/bin/etlded.* $out/bin/etlded
     '';
 
     meta = with lib; {
