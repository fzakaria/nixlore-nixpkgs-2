From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: Apply patch for CVE-2022-46663
Date: Thu, 09 Feb 2023 01:10:05 +0000
Message-ID: <215415.patch.fe3ef43dab63@nixpkgs.nixlore.dev>
In-Reply-To: <215415@nixpkgs.nixlore.dev>
References: <215415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215415/commits/fe3ef43dab633337ebaf5b2c890cb63f57929e99
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2023/02/07/7

(cherry picked from commit 5277b187cc6bfa4c30ca4d7ea261002a88675ab9)
---
 pkgs/tools/misc/less/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
index a7212ccf7648..ebb15a3fd98b 100644
--- a/pkgs/tools/misc/less/default.nix
+++ b/pkgs/tools/misc/less/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, ncurses, lessSecure ? false }:
+{ lib, stdenv, fetchurl, fetchpatch, ncurses, lessSecure ? false }:
 
 stdenv.mkDerivation rec {
   pname = "less";
@@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
     sha256 = "02f2d9d6hyf03va28ip620gjc6rf4aikmdyk47h7frqj18pbx6m6";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/advisories/GHSA-5xw7-xf7p-gm82
+      name = "CVE-2022-46663.patch";
+      url = "https://github.com/gwsw/less/commit/a78e1351113cef564d790a730d657a321624d79c.patch";
+      hash = "sha256-gWgCzoMt1WyVJVKYzkMq8HfaTlU1XUtC8fvNFUQT0sI=";
+    })
+  ];
+
   configureFlags = [ "--sysconfdir=/etc" ] # Look for ‘sysless’ in /etc.
     ++ lib.optionals lessSecure [ "--with-secure" ];
 
