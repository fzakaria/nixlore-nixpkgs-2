From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: unmark as broken on darwin
Date: Wed, 11 Aug 2021 18:57:20 +0000
Message-ID: <133535.patch.07deb55d5d18@nixpkgs.nixlore.dev>
In-Reply-To: <133535@nixpkgs.nixlore.dev>
References: <133535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133535/commits/07deb55d5d18f9212e7109c389fe5d55968b16c8
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs just fine with an overlay filtering out the broken attr
---
 pkgs/tools/system/plan9port/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 78db6e2037ee..a735e35624f7 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation {
       kovirobi
     ];
     platforms = platforms.unix;
-    broken = stdenv.isDarwin;
   };
 }
 # TODO: investigate the mouse chording support patch
