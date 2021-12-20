From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcp: fix cross compilation
Date: Mon, 20 Dec 2021 13:57:40 +0000
Message-ID: <151417.patch.2bd9f3fdb146@nixpkgs.nixlore.dev>
In-Reply-To: <151417@nixpkgs.nixlore.dev>
References: <151417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151417/commits/2bd9f3fdb146cbf467e8e3e2c4ff5bfd42071544
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dhcp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index 5a531bddcaff..71c4dc190862 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchpatch, perl, file, nettools, iputils, iproute2, makeWrapper
 , coreutils, gnused, openldap ? null
-, buildPackages, lib
+, buildPackages, lib, pkgsBuildBuild
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
       })
     ];
 
+  BUILD_CC = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
+
   nativeBuildInputs = [ perl makeWrapper ];
 
   buildInputs = [ openldap ];
