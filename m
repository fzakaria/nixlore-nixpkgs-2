From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hqplayer-desktop: don't try to de-compress already de-compressed docs
Date: Wed, 16 Jun 2021 20:59:00 +0000
Message-ID: <127138.patch.3e80c137a3bc@nixpkgs.nixlore.dev>
In-Reply-To: <127138@nixpkgs.nixlore.dev>
References: <127138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127138/commits/3e80c137a3bc00e1e9e7801c1995ecf43d6fce2f
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hqplayer-desktop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/hqplayer-desktop/default.nix b/pkgs/applications/audio/hqplayer-desktop/default.nix
index 9e9a5ecf49ae..2551c610c573 100644
--- a/pkgs/applications/audio/hqplayer-desktop/default.nix
+++ b/pkgs/applications/audio/hqplayer-desktop/default.nix
@@ -76,8 +76,6 @@ mkDerivation rec {
         --replace /usr/bin/ $out/bin/ \
         --replace /usr/share/doc/ $out/share/doc/
     done
-
-    gunzip $out/share/doc/${pname}/*.gz
   '';
 
   postFixup = ''
