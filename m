From: "TQ Hirsch" <thequux@thequux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x3270: 4.0ga9 -> 4.2ga9
Date: Mon, 01 May 2023 13:22:34 +0000
Message-ID: <229287.patch.7ea158851333@nixpkgs.nixlore.dev>
In-Reply-To: <229287@nixpkgs.nixlore.dev>
References: <229287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229287/commits/7ea158851333ac27e29df3751bac269ef9d4acdb
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also installs manpages, which admittedly only link to the website.

Release notes: https://x3270.miraheze.org/wiki/Release_Notes/suite3270/4.2ga9
---
 pkgs/applications/terminal-emulators/x3270/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/x3270/default.nix b/pkgs/applications/terminal-emulators/x3270/default.nix
index 8890d57b3203..d8234e974bf3 100644
--- a/pkgs/applications/terminal-emulators/x3270/default.nix
+++ b/pkgs/applications/terminal-emulators/x3270/default.nix
@@ -7,7 +7,7 @@
 
 let
   majorVersion = "4";
-  minorVersion = "0";
+  minorVersion = "2";
   versionSuffix = "ga9";
 in stdenv.mkDerivation rec {
   pname = "x3270";
@@ -15,7 +15,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${version}-src.tgz";
-    sha256 = "0km24rgll0s4ji6iz8lvy5ra76ds162s95y33w5px6697cwqkp9j";
+    sha256 = "01i81lh8xbpz2nbj4hv2yfdh6mpv46jq6nb7b2c3w2pmhcvhq32z";
   };
 
   buildFlags = [ "unix" ];
@@ -35,6 +35,8 @@ in stdenv.mkDerivation rec {
     expat
   ];
 
+  installTargets = [ "install" "install.man" ];
+
   meta = with lib; {
     description = "IBM 3270 terminal emulator for the X Window System";
     homepage = "http://x3270.bgp.nu/index.html";
