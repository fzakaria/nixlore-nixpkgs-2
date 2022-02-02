From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] steamPackages.steam: fix installation paths
Date: Wed, 02 Feb 2022 22:26:15 +0000
Message-ID: <157907.patch.d8b4c224e045@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/d8b4c224e045d7620e3bc9e3e3895c9afd8580e5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 88e2473801a0..4f92d1505cb1 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -14,7 +14,7 @@ in stdenv.mkDerivation {
     sha256 = "sha256-sO07g3j1Qejato2LWJ2FrW3AzfMCcBz46HEw7aKxojQ=";
   };
 
-  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   postInstall = ''
     rm $out/bin/steamdeps
@@ -33,10 +33,6 @@ in stdenv.mkDerivation {
     cp ./subprojects/steam-devices/*.rules $out/etc/udev/rules.d/
     substituteInPlace $out/etc/udev/rules.d/60-steam-input.rules \
       --replace "/bin/sh" "${bash}/bin/bash"
-
-    # this just installs a link, "steam.desktop -> /lib/steam/steam.desktop"
-    rm $out/share/applications/steam.desktop
-    sed -e 's,/usr/bin/steam,steam,g' steam.desktop > $out/share/applications/steam.desktop
   '';
 
   meta = with lib; {
