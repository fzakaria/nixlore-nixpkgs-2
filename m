From: "Robert W. Brewer" <rwb123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unixcw: fix qt wrapping
Date: Wed, 28 Jul 2021 12:58:40 +0000
Message-ID: <131816.patch.2a90cf136762@nixpkgs.nixlore.dev>
In-Reply-To: <131816@nixpkgs.nixlore.dev>
References: <131816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131816/commits/2a90cf136762cb3b038634afa08ccb9a51240b80
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/unixcw/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/radio/unixcw/default.nix b/pkgs/applications/radio/unixcw/default.nix
index 8d28215ae251..cc3017617089 100644
--- a/pkgs/applications/radio/unixcw/default.nix
+++ b/pkgs/applications/radio/unixcw/default.nix
@@ -1,5 +1,5 @@
-{lib, stdenv, fetchurl, libpulseaudio, alsa-lib , pkg-config, qt5}:
-stdenv.mkDerivation rec {
+{lib, mkDerivation, fetchurl, libpulseaudio, alsa-lib , pkg-config, qt5}:
+mkDerivation rec {
   pname = "unixcw";
   version = "3.5.1";
   src = fetchurl {
@@ -12,8 +12,6 @@ stdenv.mkDerivation rec {
   buildInputs = [libpulseaudio alsa-lib pkg-config qt5.qtbase];
   CFLAGS   ="-lasound -lpulse-simple";
 
-  dontWrapQtApps = true;
-
   meta = with lib; {
     description = "sound characters as Morse code on the soundcard or console speaker";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e9edbebedf8..a1a483e34ea9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31901,7 +31901,7 @@ in
 
   unicode-paracode = callPackage ../tools/misc/unicode { };
 
-  unixcw = callPackage ../applications/radio/unixcw { };
+  unixcw = libsForQt5.callPackage ../applications/radio/unixcw { };
 
   vault = callPackage ../tools/security/vault { };
 
