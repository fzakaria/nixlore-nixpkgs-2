From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: use nativePrefix for zic-native
Date: Tue, 23 Feb 2021 01:00:57 +0000
Message-ID: <114052.patch.a65208ca8e59@nixpkgs.nixlore.dev>
In-Reply-To: <114052@nixpkgs.nixlore.dev>
References: <114052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114052/commits/a65208ca8e593e2478b0848e6b5cbda7530a1707
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would not be able to run the install phase for a cross compile otherwise
---
 pkgs/data/misc/tzdata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 82dd336e5e50..7ab25da3cc43 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   preInstall = ''
      mv zic.o zic.o.orig
      mv zic zic.orig
-     make $makeFlags cc=${stdenv.cc.targetPrefix}cc AR=${stdenv.cc.targetPrefix}ar zic
+     make $makeFlags cc=${stdenv.cc.nativePrefix}cc AR=${stdenv.cc.nativePrefix}ar zic
      mv zic zic-native
      mv zic.o.orig zic.o
      mv zic.orig zic
