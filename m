From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rt-tests: fix formatting, install python files in proper site-packages
Date: Tue, 10 May 2022 12:14:14 +0000
Message-ID: <172330.patch.d0a81dfc709b@nixpkgs.nixlore.dev>
In-Reply-To: <172330@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330/commits/d0a81dfc709be13cbba44662e59b55c04562c62c
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rt-tests/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rt-tests/default.nix b/pkgs/os-specific/linux/rt-tests/default.nix
index 21368a15e68f..bf248b68abef 100644
--- a/pkgs/os-specific/linux/rt-tests/default.nix
+++ b/pkgs/os-specific/linux/rt-tests/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, lib, fetchurl, pkgs }:
+{ stdenv
+, lib
+, makeWrapper
+, fetchurl
+, numactl
+, python3
+}:
 
 stdenv.mkDerivation rec {
   pname = "rt-tests";
@@ -9,8 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "Q+rNdpRdsmW2gcsrfwg12EzpvO6qlEP/Mb/OWQMNmr8=";
   };
 
-  buildInputs = with pkgs;[ numactl python3 makeWrapper];
-  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/lib/python" ];
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ numactl python3 ];
+
+  makeFlags = [ "prefix=$(out)" "DESTDIR=" "PYLIB=$(out)/${pkgs.python3.sitePackages}" ];
 
   postInstall = ''
     wrapProgram "$out/bin/determine_maximum_mpps.sh" --prefix PATH : $out/bin
