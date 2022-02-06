From: "Nathaniel Griswold" <nwg@nan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irssi_fish: update for changes made to irssi src
Date: Sun, 06 Feb 2022 09:50:44 +0000
Message-ID: <158339.patch.51d95fc72a4d@nixpkgs.nixlore.dev>
In-Reply-To: <158339@nixpkgs.nixlore.dev>
References: <158339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158339/commits/51d95fc72a4d73f0864f1db1dcbdea1a1ecfbfd0
X-GitHub-Login: nwg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/irssi/fish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/irssi/fish/default.nix b/pkgs/applications/networking/irc/irssi/fish/default.nix
index df59ddec6a90..a3ee4e4ab9c7 100644
--- a/pkgs/applications/networking/irc/irssi/fish/default.nix
+++ b/pkgs/applications/networking/irc/irssi/fish/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   preConfigure = ''
-    tar xf ${irssi.src}
+    cp -a "${irssi.src}" "./${irssi.name}"
     configureFlags="$configureFlags --with-irssi-source=`pwd`/${irssi.name}"
 
     ./regen.sh
