From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fnc: Add iconv dependency required on Darwin
Date: Thu, 24 Mar 2022 18:22:13 +0000
Message-ID: <165667.patch.e76177a9f536@nixpkgs.nixlore.dev>
In-Reply-To: <165667@nixpkgs.nixlore.dev>
References: <165667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165667/commits/e76177a9f5362555bb28d90f9a1d77640f934d80
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/fnc/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/fnc/default.nix b/pkgs/applications/version-management/fnc/default.nix
index 9d3fe1519dd7..b731be14510c 100644
--- a/pkgs/applications/version-management/fnc/default.nix
+++ b/pkgs/applications/version-management/fnc/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, stdenv, zlib, ncurses }:
+{ lib, fetchurl, stdenv, zlib, ncurses, libiconv }:
 
 stdenv.mkDerivation rec {
   pname = "fnc";
@@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "1phqxh0afky7q2qmhgjlsq1awbv4254yd8wpzxlww4p7a57cp0lk";
   };
 
-  buildInputs = [ zlib ncurses ];
+  buildInputs = [ zlib ncurses ] ++
+	(lib.optional stdenv.isDarwin libiconv);
 
   makeFlags = [ "PREFIX=$(out)" ];
 
