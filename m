From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fahviewer: fix variable substitution for shortcut
Date: Fri, 28 Jan 2022 21:49:58 +0000
Message-ID: <157198.patch.3c0680b7834c@nixpkgs.nixlore.dev>
In-Reply-To: <157198@nixpkgs.nixlore.dev>
References: <157198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157198/commits/3c0680b7834c10ccfe91397794e400ae40fde368
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because single quotes are used in the sed command, the application
shortcut had the literal $out instead of the package path.
---
 pkgs/applications/science/misc/foldingathome/viewer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/foldingathome/viewer.nix b/pkgs/applications/science/misc/foldingathome/viewer.nix
index 52ca9c9e623f..75e900a0a72c 100644
--- a/pkgs/applications/science/misc/foldingathome/viewer.nix
+++ b/pkgs/applications/science/misc/foldingathome/viewer.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     dpkg-deb -x ${src} ./
-    sed -e 's|/usr/bin|$out/bin|g' -i usr/share/applications/FAHViewer.desktop
+    sed -e "s|/usr/bin|$out/bin|g" -i usr/share/applications/FAHViewer.desktop
   '';
 
   installPhase = ''
