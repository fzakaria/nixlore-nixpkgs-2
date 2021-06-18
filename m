From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] netdata: Ensure netdata-claim.sh can find the openssl binary
Date: Fri, 18 Jun 2021 17:22:36 +0000
Message-ID: <127381.patch.3d6470d3450c@nixpkgs.nixlore.dev>
In-Reply-To: <127381@nixpkgs.nixlore.dev>
References: <127381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127381/commits/3d6470d3450c6af34ccafe92c7e8ad31c6c1e343
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index e00c2bfafb31..e1694989c4a7 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, callPackage, fetchFromGitHub, autoreconfHook, pkg-config
+{ lib, stdenv, callPackage, fetchFromGitHub, autoreconfHook, pkg-config, makeWrapper
 , CoreFoundation, IOKit, libossp_uuid
 , nixosTests
 , curl, libcap, libuuid, lm_sensors, zlib
@@ -27,7 +27,7 @@ in stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
   buildInputs = [ curl.dev zlib.dev ]
     ++ optionals stdenv.isDarwin [ CoreFoundation IOKit libossp_uuid ]
     ++ optionals (!stdenv.isDarwin) [ libcap.dev libuuid.dev ]
@@ -80,6 +80,7 @@ in stdenv.mkDerivation rec {
 
   postFixup = ''
     rm -r $out/sbin
+    wrapProgram $out/bin/netdata-claim.sh --prefix PATH : ${openssl}/bin
   '';
 
   passthru.tests.netdata = nixosTests.netdata;
