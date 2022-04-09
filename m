From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foliate: Minor cleanup
Date: Sat, 09 Apr 2022 10:13:35 +0000
Message-ID: <167977.patch.bc45ba103874@nixpkgs.nixlore.dev>
In-Reply-To: <167977@nixpkgs.nixlore.dev>
References: <167977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167977/commits/bc45ba1038748effb1862645077fc3ab6be3b4db
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/foliate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/foliate/default.nix b/pkgs/applications/office/foliate/default.nix
index 7eff0ac90976..a2d0d73f7903 100644
--- a/pkgs/applications/office/foliate/default.nix
+++ b/pkgs/applications/office/foliate/default.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    echo "fixing wrapper"
     sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.github.johnfactotum.Foliate';" $out/bin/.com.github.johnfactotum.Foliate-wrapped
     ln -s $out/bin/com.github.johnfactotum.Foliate $out/bin/foliate
   '';
