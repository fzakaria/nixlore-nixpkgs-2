From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] firefox: fix build by using newer rustc
Date: Thu, 15 Dec 2022 10:11:09 +0000
Message-ID: <206219.patch.8e27fbf27872@nixpkgs.nixlore.dev>
In-Reply-To: <206219@nixpkgs.nixlore.dev>
References: <206219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206219/commits/8e27fbf2787296aee23a8227d92ecf4b7a18bd43
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FF 108 needs at least 1.63
https://hydra.nixos.org/build/201985872/nixlog/1/tail
---
 pkgs/applications/networking/browsers/firefox/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index f65fda88d7e7..6a259746fcd9 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -35,6 +35,7 @@
 , python3
 , runCommand
 , rustPackages_1_61
+, rustPackages_1_64
 , rust-cbindgen
 , unzip
 , which
@@ -142,7 +143,8 @@ assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}:
 let
   flag = tf: x: [(if tf then "--enable-${x}" else "--disable-${x}")];
 
-  inherit (rustPackages_1_61) cargo rustc rustPlatform;
+  inherit (if lib.versionAtLeast version "108" then rustPackages_1_64 else rustPackages_1_61)
+    cargo rustc rustPlatform;
 
   # Target the LLVM version that rustc is built with for LTO.
   llvmPackages0 = rustc.llvmPackages;
