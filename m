From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/43] adwaita-qt: mark broken on Darwin since it doesn't build with qt514
Date: Thu, 19 May 2022 21:04:15 +0000
Message-ID: <173671.patch.70c66de14533@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671/commits/70c66de145339a8c9ba02989644627041888bd69
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is still using qt514 instead of qt515.
---
 pkgs/data/themes/adwaita-qt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
index 37cca06a69c3..869c9beb9b7c 100644
--- a/pkgs/data/themes/adwaita-qt/default.nix
+++ b/pkgs/data/themes/adwaita-qt/default.nix
@@ -53,5 +53,6 @@ mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = teams.gnome.members ++ (with maintainers; [ ]);
     platforms = platforms.all;
+    broken = stdenv.isDarwin; # broken since 2021-12-05 on hydra, broken until qt515 will be used for darwin
   };
 }
