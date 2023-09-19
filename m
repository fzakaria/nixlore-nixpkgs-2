From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnucap: 20210107 -> 20240130-dev
Date: Tue, 19 Sep 2023 11:09:01 +0000
Message-ID: <256087.patch.1f07009ddb49@nixpkgs.nixlore.dev>
In-Reply-To: <256087@nixpkgs.nixlore.dev>
References: <256087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256087/commits/1f07009ddb49d225bad3f9c5e92cea8dba5a5efc
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last full release is so old the upgrade to a development release
seems reasonable: there may be new bugs, but also old bugs have been
fixed. It doesn't seem worth it to support both side-by-side at this
point.
---
 .../science/electronics/gnucap/default.nix       | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/gnucap/default.nix b/pkgs/applications/science/electronics/gnucap/default.nix
index 0ec10f2444fd..37056b6738dc 100644
--- a/pkgs/applications/science/electronics/gnucap/default.nix
+++ b/pkgs/applications/science/electronics/gnucap/default.nix
@@ -1,14 +1,24 @@
-{ lib, stdenv, fetchurl }:
+{ lib
+, stdenv
+, fetchurl
+, readline
+, termcap
+}:
 
 stdenv.mkDerivation rec {
   pname = "gnucap";
-  version = "20210107";
+  version = "20240130-dev";
 
   src = fetchurl {
     url = "https://git.savannah.gnu.org/cgit/gnucap.git/snapshot/${pname}-${version}.tar.gz";
-    sha256 = "12rlwd4mfc54qq1wrx5k8qk578xls5z4isf94ybkf2z6qxk4mhnj";
+    hash = "sha256-MUCtGw3BxGWgXgUwzklq5T1y9kjBTnFBa0/GK0hhl0E=";
   };
 
+  buildInputs = [
+    readline
+    termcap
+  ];
+
   doCheck = true;
 
   meta = with lib; {
