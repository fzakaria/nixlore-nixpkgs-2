From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildMozillaMach: use rust 1.61
Date: Tue, 20 Sep 2022 15:36:10 +0000
Message-ID: <192093.patch.7c48aa5fbf50@nixpkgs.nixlore.dev>
In-Reply-To: <192093@nixpkgs.nixlore.dev>
References: <192093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192093/commits/7c48aa5fbf50672bf90f4bd9394b2c7a395f15a8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 86ab36e143bb..c0aba5d5810d 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -25,7 +25,6 @@
 
 # build time
 , autoconf
-, cargo
 , dump_syms
 , makeWrapper
 , nodejs
@@ -34,9 +33,8 @@
 , pkgsCross # wasm32 rlbox
 , python3
 , runCommand
-, rustc
+, rustPackages_1_61
 , rust-cbindgen
-, rustPlatform
 , unzip
 , which
 , wrapGAppsHook
@@ -143,6 +141,8 @@ assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}:
 let
   flag = tf: x: [(if tf then "--enable-${x}" else "--disable-${x}")];
 
+  inherit (rustPackages_1_61) cargo rustc rustPlatform;
+
   # Target the LLVM version that rustc is built with for LTO.
   llvmPackages0 = rustc.llvmPackages;
   llvmPackagesBuildBuild0 = pkgsBuildBuild.rustc.llvmPackages;
