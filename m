From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exodus: fix the desktop file patch
Date: Sat, 28 Aug 2021 15:21:08 +0000
Message-ID: <136038.patch.b6ff8e22aebe@nixpkgs.nixlore.dev>
In-Reply-To: <136038@nixpkgs.nixlore.dev>
References: <136038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136038/commits/b6ff8e22aebeac2923850fc38fce408a9850f4cc
X-GitHub-Login: gcugnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escapes for ` and a %u have been added in upstream .desktop file, breaking the
patch in the derivation.

(cherry picked from commit 8ad3441f2d1c50f02f4d1326502a64d8f2bd5fb8)
---
 pkgs/applications/blockchains/exodus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 177d2a3323f9..5d8beeb20edd 100644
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
