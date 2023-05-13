From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swfmill: add -lz to LDFLAGS explicitly
Date: Sat, 13 May 2023 15:20:01 +0000
Message-ID: <231682.patch.f4785f6dd79d@nixpkgs.nixlore.dev>
In-Reply-To: <231682@nixpkgs.nixlore.dev>
References: <231682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231682/commits/f4785f6dd79d4215e8f3f15c2dbf85847bf25496
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/swfmill/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/video/swfmill/default.nix b/pkgs/tools/video/swfmill/default.nix
index c2b0efbdec80..67ffc1bd6982 100644
--- a/pkgs/tools/video/swfmill/default.nix
+++ b/pkgs/tools/video/swfmill/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   # Fixes build with GCC 6
   env.NIX_CFLAGS_COMPILE = "-std=c++03";
 
+  # Remove once updated past 0.3.5
+  env.NIX_LDFLAGS = "-lz";
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libxslt freetype libpng libxml2 ];
 
