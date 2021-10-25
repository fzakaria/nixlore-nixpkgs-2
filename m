From: "Mert" <pvtmert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] openfortivpn: fix Darwin's ppp dependency
Date: Mon, 25 Oct 2021 12:56:28 +0000
Message-ID: <142854.patch.b1123aaf33de@nixpkgs.nixlore.dev>
In-Reply-To: <142854@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854/commits/b1123aaf33de5be74fe470df7551cbb77f4cb393
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make ppp optional since it's already provided by the system
---
 pkgs/tools/networking/openfortivpn/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
index e02782cccbfd..561e6eca1165 100644
--- a/pkgs/tools/networking/openfortivpn/default.nix
+++ b/pkgs/tools/networking/openfortivpn/default.nix
@@ -1,9 +1,11 @@
 { stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config
-, openssl, ppp
+, openssl
+, ppp     ? null
 , systemd ? null }:
 
 let
   withSystemd = stdenv.isLinux && !(systemd == null);
+  withPpp     = stdenv.isLinux;
 
 in
 stdenv.mkDerivation rec {
@@ -26,15 +28,17 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [
-    openssl ppp
+    openssl
   ]
-  ++ lib.optional withSystemd systemd;
+  ++ lib.optional withSystemd systemd
+  ++ lib.optional withPpp     ppp;
 
   configureFlags = [
     "--sysconfdir=/etc"
-    "--with-pppd=${ppp}/bin/pppd"
   ]
-  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system";
+  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+  ++ lib.optional withPpp     "--with-pppd=${ppp}/bin/pppd"
+  ;
 
   enableParallelBuilding = true;
 
