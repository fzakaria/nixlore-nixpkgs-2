From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinycc: fix for darwin
Date: Mon, 18 Jul 2022 17:48:03 +0000
Message-ID: <181990.patch.1a4fed1574b3@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990/commits/1a4fed1574b301d2325d4280bbd41a7d44fa76ec
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With help from the nix on macOS matrix channel

Co-authored-by: Randy Eckenrode <randy@largeandhighquality.com>
---
 pkgs/development/compilers/tinycc/default.nix | 9 ++++++++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index d6ccc03bd32b..98b6eeb80b67 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -40,6 +40,14 @@ stdenv.mkDerivation rec {
     "--enable-cross"
   ] ++ lib.optionals stdenv.hostPlatform.isMusl [
     "--config-musl"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # force x86_64 and use rosetta on m1
+    # https://www.mail-archive.com/tinycc-devel@nongnu.org/msg10199.html
+    "--cpu=x86_64"
+    # avoid failing checks
+    # https://www.mail-archive.com/tinycc-devel@nongnu.org/msg10142.html
+    "--config-bcheck=no"
+    "--config-backtrace=no"
   ];
 
   preConfigure = ''
@@ -90,7 +98,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ joachifm AndersonTorres ];
     platforms = platforms.unix;
-    broken = stdenv.isDarwin;
   };
 }
 # TODO: more multiple outputs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49772490ff0f..36e0bc85da21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14348,7 +14348,7 @@ with pkgs;
     gconf = gnome2.GConf;
   };
 
-  tinycc = callPackage ../development/compilers/tinycc { };
+  tinycc = darwin.apple_sdk_11_0.callPackage ../development/compilers/tinycc { };
 
   tinygo = callPackage ../development/compilers/tinygo {
     llvmPackages = llvmPackages_14;
