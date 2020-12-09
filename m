From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffpdf: fix icon
Date: Wed, 09 Dec 2020 21:45:53 +0000
Message-ID: <106491.patch.5456ab02d991@nixpkgs.nixlore.dev>
In-Reply-To: <106491@nixpkgs.nixlore.dev>
References: <106491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106491/commits/5456ab02d991ea789bf7c6c7248f71f4b40d7c42
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing an icon file in `share/icons` (and not a subdirectory) prevents GNOME from display the icon.

The icon is now installed only in `share/pixmaps`.
---
 pkgs/applications/misc/diffpdf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
index 17dfd08f90b2..bce224f21b2f 100644
--- a/pkgs/applications/misc/diffpdf/default.nix
+++ b/pkgs/applications/misc/diffpdf/default.nix
@@ -34,7 +34,6 @@ mkDerivation rec {
     install -dpm755 $out/share/doc/${pname}-${version} $out/share/licenses/${pname}-${version} $out/share/icons $out/share/pixmaps $out/share/applications
     install -Dpm644 CHANGES README help.html $out/share/doc/${pname}-${version}/
     install -Dpm644 gpl-2.0.txt $out/share/licenses/${pname}-${version}/
-    install -Dpm644 images/icon.png $out/share/icons/diffpdf.png
     install -Dpm644 images/icon.png $out/share/pixmaps/diffpdf.png
 
     cat > $out/share/applications/diffpdf.desktop <<EOF
