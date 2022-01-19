From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] gmic-qt: add update script
Date: Wed, 19 Jan 2022 21:37:02 +0000
Message-ID: <155728.patch.f2f6976354c0@nixpkgs.nixlore.dev>
In-Reply-To: <155728@nixpkgs.nixlore.dev>
References: <155728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155728/commits/f2f6976354c04346aec66304ab6842e48291d1fc
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using printf for creating the hash since otherwise update-source-version would detect multiple hashes.
---
 pkgs/tools/graphics/gmic-qt/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index 2e58d85e3431..c8c2abe769c0 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -138,11 +138,6 @@ mkDerivation rec {
     wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt"
   '';
 
-  postFixup = lib.optionalString (variant == "gimp") ''
-    echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
-    wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
-  '';
-
   passthru = {
     updateScript = writeShellScript "${pname}-update-script" ''
       set -o errexit
