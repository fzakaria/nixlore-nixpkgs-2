From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Wed, 12 May 2021 19:42:47 +0000
Message-ID: <122757.patch.565ee4020205@nixpkgs.nixlore.dev>
In-Reply-To: <122757@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757/commits/565ee40202057e40b819c93a3daacfe64bd4f59f
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinyproxy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
index 9b2ad326af5b..8e159d563861 100644
--- a/pkgs/tools/networking/tinyproxy/default.nix
+++ b/pkgs/tools/networking/tinyproxy/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, perl, withDebug ? false }:
 
-with lib;
 stdenv.mkDerivation rec {
   pname = "tinyproxy";
   version = "1.11.0";
@@ -17,7 +16,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = optionals withDebug [ "--enable-debug" ]; # Enable debugging support code and methods.
 
-  meta = {
+  meta = with lib; {
     homepage = "https://tinyproxy.github.io/";
     description = "A light-weight HTTP/HTTPS proxy daemon for POSIX operating systems";
     license = licenses.gpl2Only;
