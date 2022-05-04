From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrkit: support cross compile
Date: Wed, 04 May 2022 01:07:36 +0000
Message-ID: <171470.patch.de3945a34049@nixpkgs.nixlore.dev>
In-Reply-To: <171470@nixpkgs.nixlore.dev>
References: <171470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171470/commits/de3945a340490484befc95f9dd9f9ba854f841d8
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bypass the configure time check for bitfield ordering
---
 pkgs/tools/cd-dvd/cdrkit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/cd-dvd/cdrkit/default.nix b/pkgs/tools/cd-dvd/cdrkit/default.nix
index e3d53297193f..e28d4f8b9c7e 100644
--- a/pkgs/tools/cd-dvd/cdrkit/default.nix
+++ b/pkgs/tools/cd-dvd/cdrkit/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/wodim $out/bin/cdrecord
   '';
 
+  cmakeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ "-DBITFIELDS_HTOL=0" ];
+
   makeFlags = [ "PREFIX=\$(out)" ];
 
   meta = {
