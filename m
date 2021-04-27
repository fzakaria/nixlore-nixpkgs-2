From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpPackages.composer2: 2.0.12 -> 2.0.13
Date: Tue, 27 Apr 2021 13:58:51 +0000
Message-ID: <120869.patch.191651a0ad35@nixpkgs.nixlore.dev>
In-Reply-To: <120869@nixpkgs.nixlore.dev>
References: <120869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120869/commits/191651a0ad35ce961c280714dc9c517b368e95fe
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-29472.
---
 pkgs/top-level/php-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 79e029a359b5..e718ecde9b25 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -88,12 +88,12 @@ in
     };
 
     composer2 = mkDerivation rec {
-      version = "2.0.12";
+      version = "2.0.13";
       pname = "composer";
 
       src = pkgs.fetchurl {
         url = "https://getcomposer.org/download/${version}/composer.phar";
-        sha256 = "0cd661bn63lj9lvhfz13wzydm7grrmy4q07narzfpb6g6waqrsl2";
+        sha256 = "sha256-EW/fB8ySavZGY1pqvJLYiv97AqXcNlOPgcUKfSc2bb8=";
       };
 
       dontUnpack = true;
@@ -101,11 +101,13 @@ in
       nativeBuildInputs = [ pkgs.makeWrapper ];
 
       installPhase = ''
+        runHook preInstall
         mkdir -p $out/bin
         install -D $src $out/libexec/composer/composer.phar
         makeWrapper ${php}/bin/php $out/bin/composer \
           --add-flags "$out/libexec/composer/composer.phar" \
           --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.unzip ]}
+        runHook postInstall
       '';
 
       meta = with pkgs.lib; {
