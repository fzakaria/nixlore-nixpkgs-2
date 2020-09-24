From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildGoPackage: move buildPhase to unpackPhase
Date: Thu, 24 Sep 2020 09:30:39 +0000
Message-ID: <98632.patch.406284b9df5a@nixpkgs.nixlore.dev>
In-Reply-To: <98632@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632/commits/406284b9df5a0bcfebc4ddbd1ea501af9c5c381e
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems semantically more correct
---
 pkgs/development/go-packages/generic/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 5ddd873e0167..6391d527a5d8 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -79,19 +79,17 @@ let
       combined = stdenv.mkDerivation {
         inherit (main) name;
 
-        unpackPhase = "true";
-
-        unpackCmd = "cp -r $curSrc/* ./";
-
-        buildPhase = ''
+        unpackPhase = ''
           unpackFile "${main}"
         '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
           mkdir ./${drv.majorVersion}
-          cd ./${drv.majorVersion}
+          pushd ./${drv.majorVersion}
           unpackFile "${drv.src}"
-          cd ..
+          popd
         '');
 
+        dontBuild = true;
+
         installPhase =''
           mkdir $out
           cp -r ./* $out/
