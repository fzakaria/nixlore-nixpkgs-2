From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fahcontrol: fix variable substitution for shortcut
Date: Fri, 28 Jan 2022 21:49:57 +0000
Message-ID: <157198.patch.ba785adb282a@nixpkgs.nixlore.dev>
In-Reply-To: <157198@nixpkgs.nixlore.dev>
References: <157198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157198/commits/ba785adb282aa8fc27d94a72c465b1038ee738f0
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because single quotes are used in the sed command, the application
shortcut had the literal $out instead of the package path.
---
 pkgs/applications/science/misc/foldingathome/control.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/foldingathome/control.nix b/pkgs/applications/science/misc/foldingathome/control.nix
index 1430881a3f08..e5cc02edcfbe 100644
--- a/pkgs/applications/science/misc/foldingathome/control.nix
+++ b/pkgs/applications/science/misc/foldingathome/control.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   installPhase = "cp -ar usr $out";
 
   postFixup = ''
-    sed -e 's|/usr/bin|$out/bin|g' -i $out/share/applications/FAHControl.desktop
+    sed -e "s|/usr/bin|$out/bin|g" -i $out/share/applications/FAHControl.desktop
     wrapProgram "$out/bin/FAHControl" \
       --suffix PATH : "${fahviewer.outPath}/bin" \
       --set PYTHONPATH "$out/lib/python2.7/dist-packages"
