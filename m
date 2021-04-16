From: "Daniel Hutzley" <endergeryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbry: fix .desktop file
Date: Fri, 16 Apr 2021 23:24:05 +0000
Message-ID: <119671.patch.81738ebe8735@nixpkgs.nixlore.dev>
In-Reply-To: <119671@nixpkgs.nixlore.dev>
References: <119671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119671/commits/81738ebe8735eef338eaffb9b0cbd31cfe2b4125
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
index 479616ee3ef5..512d00d74d52 100644
--- a/pkgs/applications/video/lbry/default.nix
+++ b/pkgs/applications/video/lbry/default.nix
@@ -29,7 +29,7 @@ in appimageTools.wrapAppImage rec {
     # Now, install assets such as the desktop file and icons
     install -m 444 -D ${src}/lbry.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/lbry.desktop \
-      --replace 'AppRun' '$out/bin/lbry'
+      --replace 'AppRun' $out/bin/lbry
     cp -r ${src}/usr/share/icons $out/share
   '';
 
