From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpdecimal: support cross compilation to windows
Date: Sat, 07 Aug 2021 13:05:36 +0000
Message-ID: <133016.patch.7a5f5d283dbc@nixpkgs.nixlore.dev>
In-Reply-To: <133016@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016/commits/7a5f5d283dbce65a305951f295f5d395be71c311
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The __memcpy_chk fix is similar to what is proposed here
  https://github.com/NixOS/nixpkgs/pull/132188

* We also need pthreads

Didn't test running, but compiles fine.
---
 pkgs/development/libraries/mpdecimal/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/mpdecimal/default.nix b/pkgs/development/libraries/mpdecimal/default.nix
index 224fd4985988..daed7f0bac93 100644
--- a/pkgs/development/libraries/mpdecimal/default.nix
+++ b/pkgs/development/libraries/mpdecimal/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, windows
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
     "LD=$(CC)"
   ];
 
+  # need pthreads on windows
+  buildInputs = lib.optional (stdenv.hostPlatform.libc == "msvcrt")
+    (if stdenv.hostPlatform.is64bit
+     then windows.mingw_w64_pthreads
+     else windows.pthreads);
+
+  # Link against libssp for __memcpy_chk on windows
+  NIX_LDFLAGS = lib.optionalString (stdenv.hostPlatform.libc == "msvcrt") "-lssp";
+
   outputs = [ "out" "dev" "doc" ];
 
   meta = {
