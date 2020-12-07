From: "Aamaruvi Yogamani" <38222826+Technical27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openrgb: update installCheck
Date: Mon, 07 Dec 2020 18:00:05 +0000
Message-ID: <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
In-Reply-To: <106264@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264/commits/ec9bdbccb96f81e4ff28cd82c726839287b59ef9
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use $TMPDIR for the home directory to prevent openrgb from aborting.
---
 pkgs/applications/misc/openrgb/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
index b703c4e8eab3..df9e149d9a7c 100644
--- a/pkgs/applications/misc/openrgb/default.nix
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -22,11 +22,6 @@ mkDerivation rec {
     cp 60-openrgb.rules $out/etc/udev/rules.d
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/openrgb --help > /dev/null
-  '';
-
   doInstallCheck = true;
   installCheckPhase = ''
     HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
