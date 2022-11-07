From: "Matthieu Barthel" <matthieu@imatt.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipqr: mark broken on darwin
Date: Mon, 07 Nov 2022 21:40:20 +0000
Message-ID: <200092.patch.78a694fff420@nixpkgs.nixlore.dev>
In-Reply-To: <200092@nixpkgs.nixlore.dev>
References: <200092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200092/commits/78a694fff420f5bcd52dbc266d5df96e60cf05a5
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clipqr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
index 7a83da6222a2..996018aeaff8 100644
--- a/pkgs/applications/misc/clipqr/default.nix
+++ b/pkgs/applications/misc/clipqr/default.nix
@@ -12,6 +12,7 @@
 , makeDesktopItem
 , mesa
 , pkg-config
+, stdenv
 }:
 
 buildGoModule rec {
@@ -66,5 +67,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ MatthieuBarthel ];
     homepage = "https://gitlab.com/imatt-foss/clipqr";
+    broken = stdenv.isDarwin;
   };
 }
