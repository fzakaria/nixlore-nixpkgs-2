From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: add tzdata as dependency and set tzdir env var
Date: Wed, 02 Nov 2022 13:55:00 +0000
Message-ID: <199163.patch.38f92dd3e436@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163/commits/38f92dd3e436325c489bcc898aae86df92039a1d
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs uses tzdata for up-to-date timezone information. Fixes e.g.,
https://discourse.nixos.org/t/home-manager-not-respecting-system-tz/12135
Test by for example evaluating (current-time-zone nil
"America/New_York") which should return correct offset and
time zone abbreviation for New York derived from the tzdata database
---
 pkgs/applications/editors/emacs/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 91110c48a74b..0265b37d9e59 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -14,7 +14,7 @@
 , sigtool, jansson, harfbuzz, sqlite, nixosTests
 , recurseIntoAttrs, emacsPackagesFor
 , libgccjit, targetPlatform, makeWrapper # native-comp params
-, fetchFromSavannah, fetchFromBitbucket
+, fetchFromSavannah, fetchFromBitbucket, tzdata
 
   # macOS dependencies for NS and macPort
 , AppKit, Carbon, Cocoa, IOKit, OSAKit, Quartz, QuartzCore, WebKit
@@ -235,6 +235,7 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
   postFixup = lib.optionalString (stdenv.isLinux && withX && toolkit == "lucid") ''
       patchelf --add-rpath ${lib.makeLibraryPath [ libXcursor ]} $out/bin/emacs
       patchelf --add-needed "libXcursor.so.1" "$out/bin/emacs"
+      wrapProgram $out/bin/emacs --set TZDIR ${tzdata}/share/zoneinfo
   '';
 
   passthru = {
