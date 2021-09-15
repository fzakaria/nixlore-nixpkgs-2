From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] mpd: don't override stdenv on LLVM >= 8
Date: Wed, 15 Sep 2021 01:54:50 +0000
Message-ID: <137942.patch.0b657448ced9@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942/commits/0b657448ced9891ebeb43d7b53d7181ae53867ae
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on aarch64-darwin.
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2443be3b95e2..867fb8bd4594 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20173,7 +20173,11 @@ with pkgs;
   mod_timestamp = pkgs.apacheHttpdPackages.mod_timestamp;
 
   inherit (callPackages ../servers/mpd {
-    stdenv = if stdenv.cc.isClang then llvmPackages_8.stdenv else stdenv;
+    # Requires C++17 and therefore LLVM >= 8, but we don't want to use an
+    # older LLVM if we already have a suitable one (e.g. aarch64-darwin).
+    stdenv = if stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "8"
+      then llvmPackages_8.stdenv
+      else stdenv;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit;
   }) mpd mpd-small mpdWithFeatures;
 
