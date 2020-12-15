From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: don't use multiPkgs in chrootenv
Date: Tue, 15 Dec 2020 10:31:42 +0000
Message-ID: <106957.patch.d1b6abf69d1b@nixpkgs.nixlore.dev>
In-Reply-To: <106957@nixpkgs.nixlore.dev>
References: <106957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106957/commits/d1b6abf69d1bb3501bd4ba6327a19e8932abdfab
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiPkgs makes available 32-bits versions of dependencies
on 64-bits systems, but we're not aware of any toolchains
that require this.

As discussed in
https://github.com/NixOS/nixpkgs/pull/105454#issuecomment-743984034

See also https://community.platformio.org/t/any-i686-library-dependencies-for-platformio-core/17769

Co-Authored-By: makefu <github@syntax-fehler.de>
---
 pkgs/development/arduino/platformio/chrootenv.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
index 72384c0994a2..e8a371c64c33 100644
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ b/pkgs/development/arduino/platformio/chrootenv.nix
@@ -1,7 +1,9 @@
 { lib, buildFHSUserEnv, version, src }:
 
-let
-  pio-pkgs = pkgs:
+buildFHSUserEnv {
+  name = "platformio";
+
+  targetPkgs = pkgs:
     let
       python = pkgs.python3.override {
         packageOverrides = self: super: {
@@ -19,12 +21,6 @@ let
       platformio
     ]);
 
-in buildFHSUserEnv {
-  name = "platformio";
-
-  targetPkgs = pio-pkgs;
-  multiPkgs = pio-pkgs;
-
   meta = with lib; {
     description = "An open source ecosystem for IoT development";
     homepage = "https://platformio.org";
