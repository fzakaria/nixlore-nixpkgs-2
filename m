From: "natto1784" <singh.amneesh1784@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxychains: add optional copyConfig
Date: Tue, 13 Jul 2021 07:51:45 +0000
Message-ID: <130075.patch.d7c830cc7db3@nixpkgs.nixlore.dev>
In-Reply-To: <130075@nixpkgs.nixlore.dev>
References: <130075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130075/commits/d7c830cc7db3c7874c133c291cdd7e016855608c
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/proxychains/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index 56a553c0c803..c3552689b4c1 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, copyConfig ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -19,9 +20,9 @@ stdenv.mkDerivation rec {
     substituteInPlace Makefile --replace "-Werror" "-Werror -Wno-stringop-truncation"
   '';
 
-  postInstall = ''
+  postInstall = if copyConfig then ''
     cp src/proxychains.conf $out/etc
-  '';
+  '' else ":";
 
   meta = with lib; {
     description = "Proxifier for SOCKS proxies";
