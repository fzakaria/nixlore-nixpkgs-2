From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oven-media-engine: 0.10.8 -> 0.10.10
Date: Sun, 06 Dec 2020 11:44:18 +0000
Message-ID: <106053.patch.1dacab891d04@nixpkgs.nixlore.dev>
In-Reply-To: <106053@nixpkgs.nixlore.dev>
References: <106053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106053/commits/1dacab891d04a4f8826dbe4cd3c970066741ff9a
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/oven-media-engine/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/misc/oven-media-engine/default.nix b/pkgs/servers/misc/oven-media-engine/default.nix
index 7faf8a9cfeeb..222aa9163f8b 100644
--- a/pkgs/servers/misc/oven-media-engine/default.nix
+++ b/pkgs/servers/misc/oven-media-engine/default.nix
@@ -5,6 +5,7 @@
 , bc
 , pkgconfig
 , perl
+, pcre2
 , openssl
 , zlib
 , ffmpeg
@@ -27,13 +28,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "oven-media-engine";
-  version = "0.10.8";
+  version = "0.10.10";
 
   src = fetchFromGitHub {
     owner = "AirenSoft";
     repo = "OvenMediaEngine";
     rev = "v${version}";
-    sha256 = "ec4yvS+4/rTBHGEx2OP0yoNGDtzPucFOcZJ0o0cCAHg=";
+    sha256 = "Hhp+VupXQI/JVcRHog25IrmM7cThSRLZs3WIAjHCr1g=";
   };
 
   sourceRoot = "source/src";
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ bc pkgconfig perl ];
-  buildInputs = [ openssl srt zlib ffmpeg libvpx libopus srtp jemalloc ];
+  buildInputs = [ openssl srt zlib ffmpeg libvpx libopus pcre2 srtp jemalloc ];
 
   preBuild = ''
     patchShebangs core/colorg++
