From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "alsa-firmware: 1.2.1 -> 1.2.4"
Date: Thu, 10 Jun 2021 09:51:56 +0000
Message-ID: <126462.patch.df1b3f55b385@nixpkgs.nixlore.dev>
In-Reply-To: <126462@nixpkgs.nixlore.dev>
References: <126462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126462/commits/df1b3f55b385de0cbc3614471dd92018091d68ad
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 728ea2bbe4132538c7f80643cf74ebe64b00364a.
---
 .../linux/alsa-project/alsa-firmware/default.nix   | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
index 8f53eefb1fdf..a627a7762a89 100644
--- a/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
+++ b/pkgs/os-specific/linux/alsa-project/alsa-firmware/default.nix
@@ -1,14 +1,18 @@
-{ lib, stdenv, buildPackages, autoreconfHook, fetchurl }:
+{ lib, stdenv, buildPackages, autoreconfHook, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
-  pname = "alsa-firmware";
-  version = "1.2.4";
+  name = "alsa-firmware-1.2.1";
 
   src = fetchurl {
-    url = "mirror://alsa/firmware/${pname}-${version}.tar.bz2";
-    sha256 = "1fymdjrsbndws3gy4ypm7id31261k65bh2pzyrz29z5w11ynsyxn";
+    url = "mirror://alsa/firmware/${name}.tar.bz2";
+    sha256 = "1aq8z8ajpjvcx7bwhwp36bh5idzximyn77ygk3ifs0my3mbpr8mf";
   };
 
+  patches = [ (fetchpatch {
+    url = "https://github.com/alsa-project/alsa-firmware/commit/a8a478485a999ff9e4a8d8098107d3b946b70288.patch";
+    sha256 = "0zd7vrgz00hn02va5bkv7qj2395a1rl6f8jq1mwbryxs7hiysb78";
+  }) ];
+
   nativeBuildInputs = [ autoreconfHook buildPackages.stdenv.cc ];
 
   configureFlags = [
