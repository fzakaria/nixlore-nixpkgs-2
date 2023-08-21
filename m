From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] halide: use preCheck instead of overwriting checkPhase
Date: Mon, 21 Aug 2023 13:52:12 +0000
Message-ID: <250545.patch.da893e4d1786@nixpkgs.nixlore.dev>
In-Reply-To: <250545@nixpkgs.nixlore.dev>
References: <250545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250545/commits/da893e4d17861e4a716d1d842ea141656e09a663
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index 7684ffded9ea..738ecc81a156 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -67,11 +67,8 @@ stdenv.mkDerivation rec {
 
   # Note: disable mullapudi2016_fibonacci because it requires too much
   # parallelism for remote builders
-  ctestArgs = "--output-on-failure -E 'mullapudi2016_fibonacci'";
-  checkPhase = ''
-    runHook preCheck
-    ctest ${ctestArgs}
-    runHook postCheck
+  preCheck = ''
+    checkFlagsArray+=("ARGS=-E 'mullapudi2016_fibonacci'")
   '';
 
   # Note: only openblas and not atlas part of this Nix expression
