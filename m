From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brotli: better prePatch style
Date: Tue, 13 Oct 2020 18:40:40 +0000
Message-ID: <100436.patch.dd72a7817e26@nixpkgs.nixlore.dev>
In-Reply-To: <100436@nixpkgs.nixlore.dev>
References: <100436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100436/commits/dd72a7817e26775f35fc0be4db41a5b5c58afe31
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/tools/compression/brotli/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/brotli/default.nix b/pkgs/tools/compression/brotli/default.nix
index 364230996a79..fd4872cf8442 100644
--- a/pkgs/tools/compression/brotli/default.nix
+++ b/pkgs/tools/compression/brotli/default.nix
@@ -32,11 +32,11 @@ stdenv.mkDerivation rec {
 
   # This breaks on Darwin because our cmake hook tries to make a build folder
   # and the wonderful bazel BUILD file is already there (yay case-insensitivity?)
-  prePatch = "rm BUILD"
-    # Upstream fixed this reference to runtime-path after the release
-    # and with this references g++ complains about invalid option -R
-    + ''
+  prePatch = ''
+      rm BUILD
 
+      # Upstream fixed this reference to runtime-path after the release
+      # and with this references g++ complains about invalid option -R
       sed -i 's/ -R''${libdir}//' scripts/libbrotli*.pc.in
       cat scripts/libbrotli*.pc.in
     '';
