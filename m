From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin: fix download URL
Date: Tue, 25 Aug 2020 01:35:18 +0000
Message-ID: <96221.patch.7f903676c037@nixpkgs.nixlore.dev>
In-Reply-To: <96221@nixpkgs.nixlore.dev>
References: <96221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96221/commits/7f903676c037d67bc3667587c6d1a5f64b5cb07c
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download URL layout appears to have been changed since #95889,
causing the previous URLs to become invalid. This commit fixes the URL
template to fit the new layout.
---
 pkgs/servers/jellyfin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index 5ae355ab8b28..e5a8988f50de 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
 
   # Impossible to build anything offline with dotnet
   src = fetchurl {
-    url = "https://repo.jellyfin.org/releases/server/portable/stable/combined/jellyfin_${version}.tar.gz";
+    url = "https://repo.jellyfin.org/releases/server/portable/versions/stable/combined/${version}/jellyfin_${version}.tar.gz";
     sha256 = "bqGIXS+T82jGMObMPMyYSjzQ+qZnACW4Q7WpV948crc=";
   };
 
