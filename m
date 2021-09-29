From: "Ivan Timokhin" <nixpkgs@ivan.timokhin.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chromedriver: add a package test checking the reported version
Date: Wed, 29 Sep 2021 05:54:05 +0000
Message-ID: <139838.patch.21e02f9ca0b4@nixpkgs.nixlore.dev>
In-Reply-To: <139838@nixpkgs.nixlore.dev>
References: <139838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139838/commits/21e02f9ca0b409619aadc2c4973b24e347d35481
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1106f4bafc0b444384c171c63ca78b8b6676842e)
---
 pkgs/development/tools/selenium/chromedriver/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index 43b5d2e86dd6..2371c2032dee 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -2,6 +2,7 @@
 , cairo, fontconfig, freetype, gdk-pixbuf, glib
 , glibc, gtk2, libX11, nspr, nss, pango, gconf
 , libxcb, libXi, libXrender, libXext, dbus
+, testVersion, chromedriver
 }:
 
 let
@@ -50,6 +51,9 @@ in stdenv.mkDerivation rec {
     wrapProgram "$out/bin/chromedriver" --prefix LD_LIBRARY_PATH : "${libs}"
   '';
 
+  passthru.tests.version =
+    testVersion { package = chromedriver; };
+
   meta = with lib; {
     homepage = "https://chromedriver.chromium.org/";
     description = "A WebDriver server for running Selenium tests on Chrome";
