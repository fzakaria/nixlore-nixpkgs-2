From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] bwidget: replace verbose let/in expression with rec
Date: Sun, 23 May 2021 02:27:42 +0000
Message-ID: <124095.patch.f9595e4ffc28@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/f9595e4ffc28a30ec7d223f23d67176adaf2c4d8
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/bwidget/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
index 7a799afb8a8f..34f0e8b5b495 100644
--- a/pkgs/development/libraries/bwidget/default.nix
+++ b/pkgs/development/libraries/bwidget/default.nix
@@ -1,11 +1,8 @@
 { lib, fetchurl, tcl, tk }:
 
-let
-  version = "1.9.14";
-  libPrefix = "bwidget${version}";
-in tcl.mkTclDerivation {
+tcl.mkTclDerivation rec {
   pname = "bwidget";
-  inherit version;
+  version = "1.9.14";
 
   src = fetchurl {
     url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
