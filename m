From: "YourFin" <d.junkpobox+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-shepherd 0.8.1 -> 0.9.3
Date: Thu, 15 Dec 2022 23:08:30 +0000
Message-ID: <206317.patch.864343536f70@nixpkgs.nixlore.dev>
In-Reply-To: <206317@nixpkgs.nixlore.dev>
References: <206317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206317/commits/864343536f70c1515bd7a1279567cb6486332921
X-GitHub-Login: YourFin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://git.savannah.gnu.org/cgit/shepherd.git/tree/NEWS?h=v0.9.3&id=1b0d50714ffb8d5f88674b4cbeb75e797e72aa19

Also swaps download url to mirror://
---
 pkgs/misc/gnu-shepherd/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/gnu-shepherd/default.nix b/pkgs/misc/gnu-shepherd/default.nix
index e55b9d1576e7..66f47a8f6ffb 100644
--- a/pkgs/misc/gnu-shepherd/default.nix
+++ b/pkgs/misc/gnu-shepherd/default.nix
@@ -1,20 +1,18 @@
-{ stdenv, lib, fetchurl, guile, pkg-config }:
+{ stdenv, lib, fetchurl, guile, pkg-config, guile-fibers }:
 
 stdenv.mkDerivation rec {
   pname = "gnu-shepherd";
-  version = "0.8.1";
+  version = "0.9.3";
 
   src = fetchurl {
-    url = "https://ftp.gnu.org/gnu/shepherd/shepherd-${version}.tar.gz";
-    sha256 = "sha256-0y/lhpS7U1C1/HKFzwyg2cfSQiGqWWnWxGTuPjrIP3U=";
+    url = "mirror://gnu/shepherd/shepherd-${version}.tar.gz";
+    sha256 = "0qy2yq13xhf05an5ilz7grighdxicx56211yaarqq5qigiiybc32";
   };
 
-  configureFlags = [
-    "--localstatedir=/"
-  ];
+  configureFlags = [ "--localstatedir=/" ];
 
-  buildInputs = [ guile ];
-  nativeBuildInputs = [ pkg-config guile ];
+  buildInputs = [ guile guile-fibers ];
+  nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
     homepage = "https://www.gnu.org/software/shepherd/";
