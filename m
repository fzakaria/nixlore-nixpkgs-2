From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exodus: fix the desktop file patch
Date: Fri, 27 Aug 2021 16:23:39 +0000
Message-ID: <135932.patch.8ad3441f2d1c@nixpkgs.nixlore.dev>
In-Reply-To: <135932@nixpkgs.nixlore.dev>
References: <135932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135932/commits/8ad3441f2d1c50f02f4d1326502a64d8f2bd5fb8
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escapes for ` and a %u have been added in upstream .desktop file, breaking the
patch in the derivation.
---
 pkgs/applications/blockchains/exodus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 2d5a3130c655..149b20d0dd21 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/Exodus $out/bin/exodus
     ln -s $out/exodus.desktop $out/share/applications
     substituteInPlace $out/share/applications/exodus.desktop \
-          --replace 'Exec=bash -c "cd `dirname %k` && ./Exodus"' "Exec=Exodus"
+          --replace 'Exec=bash -c "cd \`dirname %k\` && ./Exodus %u"' "Exec=Exodus %u"
   '';
 
   dontPatchELF = true;
