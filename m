From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puredata: 0.50-2 -> 0.52-1
Date: Sat, 19 Feb 2022 13:05:41 +0000
Message-ID: <160889.patch.b4fbe2db3267@nixpkgs.nixlore.dev>
In-Reply-To: <160889@nixpkgs.nixlore.dev>
References: <160889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160889/commits/b4fbe2db3267a345c16756177c8eb3b2f7831a0d
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the old source location is offline and has been moved. See
the new src URL.

Personally this fixes an issue where puredata's JACK backend segfaulted
on the long device name created by pipewire-jack.
https://github.com/pure-data/pure-data/pull/1294
---
 pkgs/applications/audio/puredata/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
index ebdc0388b965..47a246ec4cdd 100644
--- a/pkgs/applications/audio/puredata/default.nix
+++ b/pkgs/applications/audio/puredata/default.nix
@@ -2,13 +2,13 @@
 , alsa-lib, libjack2, tk, fftw
 }:
 
-stdenv.mkDerivation  rec {
+stdenv.mkDerivation rec {
   pname = "puredata";
-  version = "0.50-2";
+  version = "0.52-1";
 
   src = fetchurl {
-    url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
-    sha256 = "0dz6r6jy0zfs1xy1xspnrxxks8kddi9c7pxz4vpg2ygwv83ghpg5";
+    url = "https://msp.puredata.info/Software/pd-${version}.src.tar.gz";
+    sha256 = "sha256-e9BKGM84MtiBpY/0XI6tAAzwkOd9rlYVXrI1n/ZPmyk=";
   };
 
   nativeBuildInputs = [ autoreconfHook gettext makeWrapper ];
