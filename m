From: "Daniel Fullmer" <dfullmer@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traceroute: fix cross compilation
Date: Wed, 02 Feb 2022 03:42:20 +0000
Message-ID: <157793.patch.cecacd61dbc3@nixpkgs.nixlore.dev>
In-Reply-To: <157793@nixpkgs.nixlore.dev>
References: <157793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157793/commits/cecacd61dbc3d704fc6142d07e848250dc14274d
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding env=yes causes the Makefile to use our externally provided
environment variables for things like CC, LD, etc.
---
 pkgs/tools/networking/traceroute/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/traceroute/default.nix b/pkgs/tools/networking/traceroute/default.nix
index c941aad258cc..eeb96936aeab 100644
--- a/pkgs/tools/networking/traceroute/default.nix
+++ b/pkgs/tools/networking/traceroute/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "3669d22a34d3f38ed50caba18cd525ba55c5c00d5465f2d20d7472e5d81603b6";
   };
 
-  makeFlags = [ "prefix=$(out)" "LDFLAGS=-lm" ];
+  makeFlags = [ "prefix=$(out)" "LDFLAGS=-lm" "env=yes" ];
 
   preConfigure = ''
     sed -i 's@LIBS := \(.*\) -lm \(.*\)@LIBS := \1 \2@' Make.rules
