From: "dinkypumpkin" <dinkypumpkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] get_iplayer: removed unnecessary dependencies
Date: Tue, 22 Aug 2023 12:26:53 +0000
Message-ID: <250756.patch.299d1451d802@nixpkgs.nixlore.dev>
In-Reply-To: <250756@nixpkgs.nixlore.dev>
References: <250756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250756/commits/299d1451d802cb1041a79e486ae4378834126629
X-GitHub-Login: dinkypumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed unnecessary dependencies as described below

flvstreamer: not used by get_iplayer
rtmpdump: not used by get_iplayer
perlPackages:
    HTMLParser: pulled in by LWP
    HTMLCookies: pulled in by LWP
    XMLSimple: not used by get_iplayer

Also updated meta.description and meta.homepage - old site is defunct.
---
 pkgs/applications/misc/get_iplayer/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/get_iplayer/default.nix b/pkgs/applications/misc/get_iplayer/default.nix
index 884ee44098bf8..2483cc000f01d 100644
--- a/pkgs/applications/misc/get_iplayer/default.nix
+++ b/pkgs/applications/misc/get_iplayer/default.nix
@@ -7,8 +7,6 @@
 , perl
 , atomicparsley
 , ffmpeg
-, flvstreamer
-, rtmpdump
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -25,7 +23,7 @@ perlPackages.buildPerlPackage rec {
   nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.isDarwin shortenPerlShebang;
   buildInputs = [ perl ];
   propagatedBuildInputs = with perlPackages; [
-    HTMLParser HTTPCookies LWP LWPProtocolHttps XMLLibXML XMLSimple Mojolicious
+    LWP LWPProtocolHttps XMLLibXML Mojolicious
   ];
 
   preConfigure = "touch Makefile.PL";
@@ -36,7 +34,7 @@ perlPackages.buildPerlPackage rec {
     runHook preInstall
     mkdir -p $out/bin $out/share/man/man1
     cp get_iplayer $out/bin
-    wrapProgram $out/bin/get_iplayer --suffix PATH : ${lib.makeBinPath [ atomicparsley ffmpeg flvstreamer rtmpdump ]} --prefix PERL5LIB : $PERL5LIB
+    wrapProgram $out/bin/get_iplayer --suffix PATH : ${lib.makeBinPath [ atomicparsley ffmpeg ]} --prefix PERL5LIB : $PERL5LIB
     cp get_iplayer.1 $out/share/man/man1
     runHook postInstall
   '';
@@ -46,9 +44,9 @@ perlPackages.buildPerlPackage rec {
   '';
 
   meta = with lib; {
-    description = "Downloads TV and radio from BBC iPlayer";
+    description = "Downloads TV and radio programmes from BBC iPlayer and BBC Sounds";
     license = licenses.gpl3Plus;
-    homepage = "https://squarepenguin.co.uk/";
+    homepage = "https://github.com/get-iplayer/get_iplayer";
     platforms = platforms.all;
     maintainers = with maintainers; [ rika jgarcia ];
   };
