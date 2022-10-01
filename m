From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proggyfonts: add pre and post install hooks
Date: Sat, 01 Oct 2022 16:34:02 +0000
Message-ID: <193937.patch.4d88bdcc52c1@nixpkgs.nixlore.dev>
In-Reply-To: <193937@nixpkgs.nixlore.dev>
References: <193937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193937/commits/4d88bdcc52c19333713311adaf6af81b8709fb53
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/proggyfonts/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
index 4bcaf31357de..e8881fce3674 100644
--- a/pkgs/data/fonts/proggyfonts/default.nix
+++ b/pkgs/data/fonts/proggyfonts/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     # compress pcf fonts
     mkdir -p $out/share/fonts/misc
     rm Speedy.pcf # duplicated as Speedy11.pcf
@@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
 
     mkfontscale "$out/share/fonts/truetype"
     mkfontdir   "$out/share/fonts/misc"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
