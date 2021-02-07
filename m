From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] webrtc: propagate abseil-cpp as it is used in headers
Date: Sun, 07 Feb 2021 11:48:59 +0000
Message-ID: <112293.patch.5c5a9907132e@nixpkgs.nixlore.dev>
In-Reply-To: <112293@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293/commits/5c5a9907132e0ffb0aac95aba5f72cfa6e1256ee
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webrtc-audio-processing/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
index 1472960b82ff..3035d096d20b 100644
--- a/pkgs/development/libraries/webrtc-audio-processing/default.nix
+++ b/pkgs/development/libraries/webrtc-audio-processing/default.nix
@@ -8,7 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "0vwkw5xw8l37f5vbzbkipjsf03r7b8nnrfbfbhab8bkvf79306j4";
   };
 
-  buildInputs = [ meson abseil-cpp ninja ] ++
+  propagatedBuildInputs = [ abseil-cpp ];
+  buildInputs = [ meson ninja ] ++
     lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks;
       [ ApplicationServices ]);
 
