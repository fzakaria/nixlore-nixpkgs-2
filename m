From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] davmail: add runHook preInstall and runHook postInstall
Date: Thu, 13 May 2021 16:24:48 +0000
Message-ID: <122856.patch.b0e031307ba6@nixpkgs.nixlore.dev>
In-Reply-To: <122856@nixpkgs.nixlore.dev>
References: <122856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122856/commits/b0e031307ba64c3e048c1f8ff7284a834f934b87
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply hint from nixpkgs-hammer: missing-phase-hooks

installPhase should probably contain runHook preInstall and runHook
postInstall.
---
 pkgs/applications/networking/davmail/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
index 1889d34b1d42..b3477af1cdfe 100644
--- a/pkgs/applications/networking/davmail/default.nix
+++ b/pkgs/applications/networking/davmail/default.nix
@@ -13,11 +13,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper unzip ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/share/davmail
     cp -vR ./* $out/share/davmail
     makeWrapper $out/share/davmail/davmail $out/bin/davmail \
       --prefix PATH : ${jre}/bin \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ glib gtk2 libXtst ]}
+    runHook postInstall
   '';
 
   meta = with lib; {
