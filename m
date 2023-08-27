From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] remnote: refactor using stdenv
Date: Sun, 27 Aug 2023 13:20:35 +0000
Message-ID: <251774.patch.1ab44aed908a@nixpkgs.nixlore.dev>
In-Reply-To: <251774@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774/commits/1ab44aed908a23300c61fd535474d6166af252a9
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 2abd38beabc5e..3fa2469ccc28b 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,6 +1,6 @@
-{ lib, fetchurl, appimageTools }:
+{ lib, stdenv, fetchurl, appimageTools }:
 
-appimageTools.wrapType2 rec {
+stdenv.mkDerivation rec {
   pname = "remnote";
   version = "1.12.18";
 
