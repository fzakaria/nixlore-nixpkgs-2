From: "Sebastian" <sebastian@topobyte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] briar-desktop: use tor binary shipped by upstream
Date: Tue, 25 Jul 2023 14:52:39 +0000
Message-ID: <245398.patch.94d288510981@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398/commits/94d28851098148a93ed07d4f7ce5636e4e996c82
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../briar-desktop/default.nix                 | 20 +------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix b/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
index 4bdc8f7f6deb..ab8418da423f 100644
--- a/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/briar-desktop/default.nix
@@ -1,21 +1,14 @@
 { lib
 , stdenv
+, zstd
 , fetchurl
 , openjdk
 , libnotify
 , makeWrapper
-, tor
-, p7zip
 , bash
-, writeScript
 }:
 let
 
-  briar-tor = writeScript "briar-tor" ''
-    #! ${bash}/bin/bash
-    exec ${tor}/bin/tor "$@"
-  '';
-
 in
 stdenv.mkDerivation rec {
   pname = "briar-desktop";
@@ -30,7 +23,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
-    p7zip
   ];
 
   installPhase = ''
@@ -43,16 +35,6 @@ stdenv.mkDerivation rec {
       ]}"
   '';
 
-  fixupPhase = ''
-    # Replace the embedded Tor binary (which is in a Tar archive)
-    # with one from Nixpkgs.
-    cp ${briar-tor} ./tor
-    for arch in {aarch64,armhf,x86_64}; do
-      7z a tor_linux-$arch.zip tor
-      7z a $out/lib/briar-desktop.jar tor_linux-$arch.zip
-    done
-  '';
-
   meta = with lib; {
     description = "Decentalized and secure messnger";
     homepage = "https://code.briarproject.org/briar/briar-desktop";
