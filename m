From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gnustep.gorm: align with other packages
Date: Fri, 07 May 2021 17:36:01 +0000
Message-ID: <122057.patch.2db931fb49d5@nixpkgs.nixlore.dev>
In-Reply-To: <122057@nixpkgs.nixlore.dev>
References: <122057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122057/commits/2db931fb49d59847dc5ed41b46de2379abe33981
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/gorm/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnustep/gorm/default.nix b/pkgs/desktops/gnustep/gorm/default.nix
index 3817edad36bd..bacb822c5ffa 100644
--- a/pkgs/desktops/gnustep/gorm/default.nix
+++ b/pkgs/desktops/gnustep/gorm/default.nix
@@ -1,13 +1,11 @@
-{ fetchurl, base, back, gsmakeDerivation, gui }:
-let
+{ fetchzip, base, back, gsmakeDerivation, gui }:
+gsmakeDerivation rec {
+  pname = "gorm";
   version = "1.2.26";
-in
-gsmakeDerivation {
-  name = "gorm-${version}";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "ftp://ftp.gnustep.org/pub/gnustep/dev-apps/gorm-${version}.tar.gz";
-    sha256 = "063f8rlz8py931hfrh95jxvr68bzs33bvckfigzbagp73n892jnw";
+    sha256 = "1j0n8rdwvp9082vgkw8w430gvljli04zclkxi9gpdr43nj97gwdf";
   };
   buildInputs = [ base back gui ];
 
