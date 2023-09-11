From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20220506 -> 20230906
Date: Mon, 11 Sep 2023 08:11:23 +0000
Message-ID: <254476.c1713384066@nixpkgs.nixlore.dev>
In-Reply-To: <254476@nixpkgs.nixlore.dev>
References: <254476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254476#issuecomment-1713384066
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the aarch64-darwin build (not tested on x86_64-darwin as I don't have hardware) with this patch:

[PATCH] schismtracker: fix darwin build
```diff
From 5e587172da2fed6a1d7387d0c94be9c2bcd32ae4 Mon Sep 17 00:00:00 2001
From: iliana etaoin <iliana@buttslol.net>
Date: Mon, 11 Sep 2023 00:46:44 -0700
Subject: [PATCH] schismtracker: fix darwin build

---
 pkgs/applications/audio/schismtracker/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix                   | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
index 268603e5d45..07ff60e992a 100644
--- a/pkgs/applications/audio/schismtracker/default.nix
+++ b/pkgs/applications/audio/schismtracker/default.nix
@@ -6,6 +6,7 @@
 , python3
 , SDL2
 , libXext
+, Cocoa
 }:
 
 stdenv.mkDerivation rec {
@@ -24,10 +25,16 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook python3 ];
 
-  buildInputs = [ SDL2 ] ++ lib.optionals stdenv.isLinux [ alsa-lib libXext ];
+  buildInputs = [ SDL2 ]
+    ++ lib.optionals stdenv.isLinux [ alsa-lib libXext ]
+    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
 
   enableParallelBuilding = true;
 
+  preConfigure = lib.optionalString stdenv.isDarwin ''
+    sed s,lSDL2main,lSDL2, -i configure.ac
+  '';
+
   meta = with lib; {
     description = "Music tracker application, free reimplementation of Impulse Tracker";
     homepage = "http://schismtracker.org/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd8e187dba4..5b51c29882c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30726,7 +30726,9 @@ with pkgs;
 
   ptcollab = libsForQt5.callPackage ../applications/audio/ptcollab { };
 
-  schismtracker = callPackage ../applications/audio/schismtracker { };
+  schismtracker = callPackage ../applications/audio/schismtracker {
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
 
   jnetmap = callPackage ../applications/networking/jnetmap { };
 
```
