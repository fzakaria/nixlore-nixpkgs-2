From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Mon, 29 Mar 2021 08:46:41 +0000
Message-ID: <117895.c809194520@nixpkgs.nixlore.dev>
In-Reply-To: <117895@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#issuecomment-809194520
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff is also an option:

```diff
diff --git i/pkgs/development/tools/jq/default.nix w/pkgs/development/tools/jq/default.nix
index ad4304fc6e1..f31950a9a23 100644
--- i/pkgs/development/tools/jq/default.nix
+++ w/pkgs/development/tools/jq/default.nix
@@ -1,18 +1,47 @@
-{ lib, stdenv, nixosTests, fetchurl, oniguruma }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, autoreconfHook
+, onigurumaSupport ? true
+, oniguruma
+}:
 
 stdenv.mkDerivation rec {
   pname = "jq";
   version = "1.6";
 
-  src = fetchurl {
-    url =
-      "https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
-    sha256 = "0wmapfskhzfwranf6515nzmm84r7kwljgfs7dg6bjgxakbicis2x";
+  src = fetchFromGitHub {
+    owner = "stedolan";
+    repo = pname;
+    rev = "jq-${version}";
+    sha256 = "CIE8vumQPGK+TFAncmpBijANpFALLTadOvkob0gVzro=";
   };
 
+  patches = [
+    # https://github.com/stedolan/jq/pull/2292
+    (fetchpatch {
+      url = "https://github.com/stedolan/jq/pull/2292/commits/f6a69a6e52b68a92b816a28eb20719a3d0cb51ae.patch";
+      sha256 = "pTM5FZ6hFs5Rdx+W2dICSS2lcoLY1Q//Lan3Hu8Gr58=";
+    })
+  ];
+
   outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
 
-  buildInputs = [ oniguruma ];
+  buildInputs = lib.optionals onigurumaSupport [ oniguruma ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  # Their script that writes the version that's eventually compiled and printed
+  # in `jq --help` relies on a .git directory which our src doesn't keep. If
+  # switching to using an src from a release tarball, this hook shouldn't be needed.
+  preConfigure = ''
+    echo "#!/bin/sh" > scripts/version
+    echo "echo ${version}" >> scripts/version
+    patchShebangs scripts/version
+  '';
 
   configureFlags = [
     "--bindir=\${bin}/bin"
@@ -20,6 +49,7 @@ stdenv.mkDerivation rec {
     "--datadir=\${doc}/share"
     "--mandir=\${man}/share/man"
   ]
+    ++ lib.optional (!onigurumaSupport) "--with-oniguruma=no"
   # jq is linked to libjq:
     ++ lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
 

```

But it still requires a small `preConfigure` script to make the correct version get compiled into the executable, as our src doesn't have a `.git` directory. I still think it's slightly better, but @KAction feel free to discard this suggestion. My best argument is that it's a good practice to apply patches send upstream when we send them.
