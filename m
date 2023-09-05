From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciiquarium-transparent: apply suggestions
Date: Tue, 05 Sep 2023 14:49:40 +0000
Message-ID: <253439.patch.5b37c583a2f1@nixpkgs.nixlore.dev>
In-Reply-To: <253439@nixpkgs.nixlore.dev>
References: <253439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253439/commits/5b37c583a2f1cd38f3ffd31b9d3ce138da90e34c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciiquarium-transparent/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/asciiquarium-transparent/package.nix b/pkgs/by-name/as/asciiquarium-transparent/package.nix
index 84eaabae83d75..2472d5015dafa 100644
--- a/pkgs/by-name/as/asciiquarium-transparent/package.nix
+++ b/pkgs/by-name/as/asciiquarium-transparent/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   makeWrapper,
   perlPackages,
-  ...
 }:
 stdenv.mkDerivation {
   pname = "asciiquarium-transparent";
@@ -18,14 +17,14 @@ stdenv.mkDerivation {
   nativeBuildInputs = [makeWrapper];
   buildInputs = [perlPackages.perl];
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     cp asciiquarium $out/bin/asciiquarium
     wrapProgram $out/bin/asciiquarium --set PERL5LIB ${perlPackages.makeFullPerlPath [perlPackages.TermAnimation]}
+    runHook postInstall
   '';
   meta = with lib; {
-    description = mdDoc ''
-      Asciiquarum with a few patches
-    '';
+    description = "An aquarium/sea animation in ASCII art (with option of transparent background)";
     mainProgram = "asciiquarium";
     homepage = "https://github.com/nothub/asciiquarium";
     license = with licenses; [gpl2Only];
