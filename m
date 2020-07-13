From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flutterPackages: Change filename to avoid uncesseracy declarations
Date: Mon, 13 Jul 2020 13:28:50 +0000
Message-ID: <93066.patch.9c4158a325db@nixpkgs.nixlore.dev>
In-Reply-To: <93066@nixpkgs.nixlore.dev>
References: <93066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93066/commits/9c4158a325dbfaf44be0db14dfd0d3be1077c5bf
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 9 +++------
 pkgs/development/compilers/flutter/flutter.nix | 2 +-
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 157cc2279230..f066b1fd84a2 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -6,27 +6,24 @@ let
     let files = builtins.attrNames (builtins.readDir dir);
     in map (f: dir + ("/" + f)) files;
 in {
-  stable = mkFlutter rec {
+  stable = mkFlutter {
     pname = "flutter";
     channel = "stable";
     version = "1.17.5";
-    filename = "flutter_linux_${version}-${channel}.tar.xz";
     sha256Hash = "0kapja3nh7dfhjbn2np02wghijrjnpzsv4hz10fj54hs8hdx19di";
     patches = getPatches ./patches/stable;
   };
-  beta = mkFlutter rec {
+  beta = mkFlutter {
     pname = "flutter-beta";
     channel = "beta";
     version = "1.19.0-4.3.pre";
-    filename = "flutter_linux_${version}-${channel}.tar.xz";
     sha256Hash = "1hlkvvcfy53g69qnqq29izh5c0ylmx4w9m5kb78x97yld6jzf37p";
     patches = getPatches ./patches/beta;
   };
-  dev = mkFlutter rec {
+  dev = mkFlutter {
     pname = "flutter-dev";
     channel = "dev";
     version = "1.17.0-dev.5.0";
-    filename = "flutter_linux_${version}-${channel}.tar.xz";
     sha256Hash = "0ks2jf2bd42y2jsc91p33r57q7j3m94d8ihkmlxzwi53x1mwp0pk";
     patches = getPatches ./patches/beta;
   };
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index fad2a646a165..62ba5326c1f7 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -1,5 +1,5 @@
 { channel, pname, version, sha256Hash, patches
-, filename ? "flutter_linux_v${version}-${channel}.tar.xz" }:
+, filename ? "flutter_linux_${version}-${channel}.tar.xz" }:
 
 { bash, buildFHSUserEnv, cacert, coreutils, git, makeWrapper, runCommand, stdenv
 , fetchurl, alsaLib, dbus, expat, libpulseaudio, libuuid, libX11, libxcb
