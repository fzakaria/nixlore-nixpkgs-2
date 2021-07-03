From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: Disable libvpx support when cross-compiling
Date: Sat, 03 Jul 2021 09:51:35 +0000
Message-ID: <129105.patch.f14c9b910b2b@nixpkgs.nixlore.dev>
In-Reply-To: <129105@nixpkgs.nixlore.dev>
References: <129105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129105/commits/f14c9b910b2bb87bb258590678f2eb22086f641b
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because libvpx fails to cross-compile.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index d52abd4ab09f..47e31ecede9f 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -60,7 +60,7 @@ let
 
   vaapiSupport = reqMin "0.6" && ((isLinux || isFreeBSD) && !isAarch32);
 
-  vpxSupport = reqMin "0.6" && !isAarch32;
+  vpxSupport = reqMin "0.6" && !isAarch32 && (stdenv.hostPlatform == stdenv.buildPlatform);
 in
 
 assert openglSupport -> libGL != null && libGLU != null;
