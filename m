From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iim: fixup
Date: Sat, 27 Jun 2020 04:27:39 +0000
Message-ID: <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
In-Reply-To: <91657@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657/commits/bfc46fec84c7cdf60e88e0a8f26b76ada124fc35
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/irc/iim/default.nix | 17 +++++++----------
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/irc/iim/default.nix b/pkgs/applications/networking/irc/iim/default.nix
index 05043b41dc08..429e5dc3564f 100644
--- a/pkgs/applications/networking/irc/iim/default.nix
+++ b/pkgs/applications/networking/irc/iim/default.nix
@@ -1,23 +1,20 @@
-with import <nixpkgs> {}; stdenv.mkDerivation {
+{ lib, stdenv }:
+stdenv.mkDerivation {
   name = "iim";
 
-  src = fetchgit {
+  src = builtins.fetchGit {
     url = "https://github.com/c00kiemon5ter/iim";
     rev = "220958e4e00156cbf67bf3cb4d60af25094f5428";
-    sha256 = "1db51bf6kj3718k3z4mwrh8p90ns1f2yxcyrj8ykkg0x61qzh5mz";
   };
 
   buildPhase = "make iim CFLAGS='-D_GNU_SOURCE -std=c99 -Os -Wall -Wextra -pedantic'";
 
-  installPhase = ''
-    mkdir -p $out/bin;
-    cp iim $out/bin
-  '';
+  installPhase = "install -D iim $out/bin/iim";
 
-  meta = {
+  meta = with lib; {
     homepage = "https://github.com/c00kiemon5ter/iim";
-    license = stdenv.lib.licenses.mit;
+    license = licenses.mit;
     description = "iim is as a complete rewrite of the original ii from suckless.org";
-    platforms = stdenv.lib.platforms.unix;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f1dc0cf1da0..6313a3c447f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23031,6 +23031,8 @@ in
     stdenv = gccStdenv;
   };
 
+  iim = callPackage ../applications/networking/irc/iim { };
+
   ike = callPackage ../applications/networking/ike { };
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
