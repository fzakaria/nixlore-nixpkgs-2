From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredwg: 0.12.4 -> 0.12.5
Date: Fri, 02 Dec 2022 18:22:47 +0000
Message-ID: <204158.patch.603b0255800d@nixpkgs.nixlore.dev>
In-Reply-To: <204158@nixpkgs.nixlore.dev>
References: <204158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204158/commits/603b0255800d6097ca3eeaf02ae221a776b070b7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libredwg/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libredwg/default.nix b/pkgs/development/libraries/libredwg/default.nix
index ad7a7e5473e9..a8893aee4d30 100644
--- a/pkgs/development/libraries/libredwg/default.nix
+++ b/pkgs/development/libraries/libredwg/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, texinfo, pcre2
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, git, pkg-config, texinfo, pcre2
 , enablePython ? false, python ? null, swig, libxml2, ncurses
 }:
 let
@@ -6,17 +6,18 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libredwg";
-  version = "0.12.4";
+  version = "0.12.5";
 
   src = fetchFromGitHub {
     owner = "LibreDWG";
     repo = pname;
     rev = version;
-    sha256 = "sha256-CZZ5/uCls2tY3PKmD+hBBvp7d7KX8nZuCPf03sa4iXc=";
     fetchSubmodules = true;
+    leaveDotGit = true;
+    sha256 = "sha256-8j7+CibMGbKlmQuhN+B/N4D5Gzho38FdFdFt5Qscmn8=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config texinfo ]
+  nativeBuildInputs = [ autoreconfHook git pkg-config texinfo ]
     ++ lib.optional enablePython swig;
 
   buildInputs = [ pcre2 ]
@@ -34,7 +35,6 @@ stdenv.mkDerivation rec {
   checkInputs = lib.optionals enablePython [ libxml2 libxml2.dev ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin && stdenv.isAarch64;
     description = "Free implementation of the DWG file format";
     homepage = "https://savannah.gnu.org/projects/libredwg/";
     maintainers = with maintainers; [ tweber ];
