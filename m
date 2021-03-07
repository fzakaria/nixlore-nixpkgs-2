From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstxtns-utils: use stdenvNoCC
Date: Sun, 07 Mar 2021 12:51:41 +0000
Message-ID: <115331.patch.df885b718cce@nixpkgs.nixlore.dev>
In-Reply-To: <115331@nixpkgs.nixlore.dev>
References: <115331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115331/commits/df885b718cce7350bd510b2461dcc60e072070eb
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv (with compiler, etc.) is not used in this package
https://github.com/NixOS/nixpkgs/pull/115225#discussion_r588833299
---
 pkgs/tools/text/zstxtns-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/zstxtns-utils/default.nix b/pkgs/tools/text/zstxtns-utils/default.nix
index 839a54933742..eebf0785394f 100644
--- a/pkgs/tools/text/zstxtns-utils/default.nix
+++ b/pkgs/tools/text/zstxtns-utils/default.nix
@@ -5,10 +5,10 @@
 , lib
 , makeWrapper
 , moreutils
-, stdenv
+, stdenvNoCC
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "zstxtns-utils";
   version = "0.0.3";
 
