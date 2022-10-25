From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smokeping: Link to test
Date: Tue, 25 Oct 2022 13:56:29 +0000
Message-ID: <197743.patch.dc7fded7aade@nixpkgs.nixlore.dev>
In-Reply-To: <197743@nixpkgs.nixlore.dev>
References: <197743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197743/commits/dc7fded7aadec9d83ba8b3f6e43a72cfaf3c80aa
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/smokeping/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/smokeping/default.nix b/pkgs/tools/networking/smokeping/default.nix
index 6d0d52271111..2b4a12bc7378 100644
--- a/pkgs/tools/networking/smokeping/default.nix
+++ b/pkgs/tools/networking/smokeping/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fping, rrdtool, perlPackages }:
+{ lib, stdenv, fetchurl, fping, rrdtool, perlPackages, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "smokeping";
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mv $out/htdocs/smokeping.fcgi.dist $out/htdocs/smokeping.fcgi
   '';
+
+  passthru.tests.smokeping = nixosTests.smokeping;
+
   meta = {
     description = "Network latency collector";
     homepage = "http://oss.oetiker.ch/smokeping";
