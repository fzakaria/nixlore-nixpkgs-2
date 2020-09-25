From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxpaint: install desktop file
Date: Fri, 25 Sep 2020 14:00:51 +0000
Message-ID: <98757.patch.b9b0217474f1@nixpkgs.nixlore.dev>
In-Reply-To: <98757@nixpkgs.nixlore.dev>
References: <98757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98757/commits/b9b0217474f1b6f6ef7e37aa80d0f3481435bc3a
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit faec169f0d0beb660ec6a2cea452c38e5430cdf8)
---
 pkgs/games/tuxpaint/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
index ea37ded6b6cd..a5bea42d04e5 100644
--- a/pkgs/games/tuxpaint/default.nix
+++ b/pkgs/games/tuxpaint/default.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation rec {
   };
 
   postInstall = ''
+    # Install desktop file
+    mkdir -p $out/share/applications
+    cp hildon/tuxpaint.xpm $out/share/pixmaps
+    sed -e "s+Exec=tuxpaint+Exec=$out/bin/tuxpaint+" < src/tuxpaint.desktop > $out/share/applications/tuxpaint.desktop
+ 
+    # Install stamps
     tar xzf $stamps
     cd tuxpaint-stamps-2014.08.23
     make install-all PREFIX=$out
