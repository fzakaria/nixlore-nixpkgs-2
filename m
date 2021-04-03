From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradio: remove volk cmake flags mistakenly added
Date: Sat, 03 Apr 2021 20:36:43 +0000
Message-ID: <118431.patch.07700e51dc3c@nixpkgs.nixlore.dev>
In-Reply-To: <118431@nixpkgs.nixlore.dev>
References: <118431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118431/commits/07700e51dc3c9671b878eadb835a242c8ad65953
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/118345#discussion_r606706207
---
 pkgs/applications/radio/gnuradio/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index cb464bde16ef..d622fef424d2 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -260,9 +260,6 @@ stdenv.mkDerivation rec {
       "-DLIBGSM_LIBRARIES=${gsm}/lib/libgsm.so"
       "-DLIBGSM_INCLUDE_DIRS=${gsm}/include/gsm"
     ]
-    ++ lib.optionals (hasFeature "volk" features && volk != null) [
-      "-DENABLE_INTERNAL_VOLK=OFF"
-    ]
   ;
 
   postInstall = shared.postInstall
