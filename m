From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparse: 0.5.0 -> 0.6.3 and fixes
Date: Wed, 18 Aug 2021 14:53:27 +0000
Message-ID: <134638.r732973243@nixpkgs.nixlore.dev>
In-Reply-To: <134638@nixpkgs.nixlore.dev>
References: <134638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134638#pullrequestreview-732973243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I came up with:

```
-{ callPackage, fetchurl, lib, stdenv, gcc-unwrapped, glibc, gtk3, pkg-config, libxml2, llvm, perl, sqlite }:
+{ callPackage, fetchurl, lib, stdenv, gtk3, pkg-config, libxml2, llvm, perl, sqlite }:

-stdenv.mkDerivation rec {
+let
+  GCC_BASE = "${stdenv.cc.cc}/lib/gcc/${stdenv.hostPlatform.uname.processor}-unknown-linux-gnu/${stdenv.cc.cc.version}";
+in stdenv.mkDerivation rec {
   pname = "sparse";
   version = "0.6.3";

@@ -9,20 +11,20 @@ stdenv.mkDerivation rec {
     sha256 = "16d8c4dhipjzjf8z4z7pix1pdpqydz0v4r7i345f5s09hjnxpxnl";
   };

-  GCC_BASE = "${gcc-unwrapped}/lib/gcc/${stdenv.hostPlatform.uname.processor}-unknown-linux-gnu/${gcc-unwrapped.version}";
   preConfigure = ''
-    sed -i 's|"/usr/include"|"${glibc.dev}/include"|' pre-process.c
+    sed -i 's|"/usr/include"|"${stdenv.cc.libc.dev}/include"|' pre-process.c
     sed -i 's|qx(\$ccom -print-file-name=)|"${GCC_BASE}"|' cgcc
     makeFlags+=" PREFIX=$out"
   '';

   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk3.dev libxml2 llvm perl sqlite.dev ];
+  buildInputs = [ gtk3 libxml2 llvm perl sqlite ];
   doCheck = true;
   buildFlags = "GCC_BASE:=${GCC_BASE}";

   passthru.tests = {
     simple-execution = callPackage ./tests.nix { };
+    inherit GCC_BASE;
   };

   meta = {
   ```
