From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpd: restrict stdenv override to x86_64-darwin
Date: Sun, 28 Nov 2021 02:35:13 +0000
Message-ID: <147646.patch.c544e709d125@nixpkgs.nixlore.dev>
In-Reply-To: <147646@nixpkgs.nixlore.dev>
References: <147646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147646/commits/c544e709d1256166941610d724b0c7a091399ace
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see also: 2ae8d4b
newer mpd versions require c++17, which is troublesome
with the 10.12 sdk used for x86_64-darwin stdenvs, but
the binary sdk on aarch64-darwin has c++17. more crucially,
llvmPackages_8.compiler-rt is busted on aarch64-darwin.
this makes mpd build on both darwin archs.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc5728ac01ed..eda4b1102600 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20971,7 +20971,7 @@ with pkgs;
   mod_timestamp = apacheHttpdPackages.mod_timestamp;
 
   inherit (callPackages ../servers/mpd {
-    stdenv = if stdenv.cc.isClang then llvmPackages_8.stdenv else stdenv;
+    stdenv = if (with stdenv; cc.isClang && isx86_64) then llvmPackages_8.stdenv else stdenv;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit;
   }) mpd mpd-small mpdWithFeatures;
 
