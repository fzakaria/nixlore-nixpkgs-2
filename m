From: "SaltyKitkat" <954537646@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: remove useless deps
Date: Mon, 23 May 2022 03:12:32 +0000
Message-ID: <174070.patch.17e6207743d4@nixpkgs.nixlore.dev>
In-Reply-To: <174070@nixpkgs.nixlore.dev>
References: <174070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174070/commits/17e6207743d4e547dc5a090174fad03436e43e24
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index d0b02caff04c..da69f4fde8dc 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, appimageTools, makeWrapper, autoPatchelfHook, electron, git, curl, expat, gcc, openssl, zlib }:
+{ lib, stdenv, fetchurl, appimageTools, makeWrapper, autoPatchelfHook, electron, curl, expat, openssl, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "logseq";
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --prefix PATH : ${lib.makeBinPath [ git ]} \
       --add-flags $out/share/${pname}/resources/app
   '';
 
