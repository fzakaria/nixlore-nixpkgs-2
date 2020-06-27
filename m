From: "derped" <derped@ophanim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmysofa: fix profiling messages
Date: Sat, 27 Jun 2020 00:59:45 +0000
Message-ID: <91645.patch.ca3dc7e6fd7e@nixpkgs.nixlore.dev>
In-Reply-To: <91645@nixpkgs.nixlore.dev>
References: <91645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91645/commits/ca3dc7e6fd7eab7c479bb2e49012587454851fa8
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libmysofa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/audio/libmysofa/default.nix b/pkgs/development/libraries/audio/libmysofa/default.nix
index 5324fe0685d6..c2b2725c19cc 100644
--- a/pkgs/development/libraries/audio/libmysofa/default.nix
+++ b/pkgs/development/libraries/audio/libmysofa/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
 
-  cmakeFlags = [ "-DBUILD_TESTS=OFF" ];
+  cmakeFlags = [ "-DBUILD_TESTS=OFF" "-DCODE_COVERAGE=OFF" ];
 
   meta = with stdenv.lib; {
     description = "Reader for AES SOFA files to get better HRTFs";
