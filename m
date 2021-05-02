From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: fix static build
Date: Sun, 02 May 2021 09:35:58 +0000
Message-ID: <121483.patch.73447fb43f64@nixpkgs.nixlore.dev>
In-Reply-To: <121483@nixpkgs.nixlore.dev>
References: <121483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121483/commits/73447fb43f64da9fd2cd4315b58736339e22e2b6
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rhash/default.nix | 42 +++++++++++++++++++++++++--
 pkgs/top-level/static.nix             |  5 ++++
 2 files changed, 44 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index c602ec622cd2..981433d56fa4 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, which }:
+{ lib, stdenv, fetchFromGitHub, which
+, isStatic ? stdenv.hostPlatform.isStatic
+, fetchpatch
+}:
 
 stdenv.mkDerivation rec {
   version = "1.4.1";
@@ -11,16 +14,49 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-kmi1FtJYPBUdMfJlzEsQkTwcYB99isP3yzH1EYlk54g=";
   };
 
-  nativeBuildInputs = [ which ];
+  patches = [
+    ( fetchpatch {
+      url = "https://github.com/rhash/RHash/pull/160/commits/ff3cfb65e4d8ed64a40d61213c36f328c1e44aef.patch";
+      sha256 = "1ppir5is2nr4bvsx7d19qcd15qdscg43fr3chqzbv19z85n2yzh8";
+    })
+  ];
+
+  nativeBuildInputs = [
+    which
+  ] ++ lib.optionals isStatic [
+    # needed for ar
+    stdenv.cc.bintools.bintools
+  ];
+
+  preConfigure = ''
+    patchShebangs configure
+  '';
 
   # configure script is not autotools-based, doesn't support these options
   configurePlatforms = [ ];
+  configureFlags = lib.optionals isStatic [
+    "--enable-static"
+    "--enable-lib-static"
+    "--disable-lib-shared"
+  ];
+
+  makeFlags = lib.optionals isStatic [
+    "lib-static"
+  ];
 
   doCheck = true;
 
   checkTarget = "test-full";
 
-  installTargets = [ "install" "install-lib-shared" "install-lib-so-link" "install-lib-headers" ];
+  installTargets = [
+    "install"
+    "install-lib-headers"
+  ] ++ lib.optionals (!isStatic) [
+    "install-lib-so-link"
+    "install-lib-shared"
+  ] ++ lib.optionals isStatic [
+    "install-lib-static"
+  ];
 
   meta = with lib; {
     homepage = "http://rhash.sourceforge.net/";
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index e73eba8e1422..dc4a5908d23b 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -140,4 +140,9 @@ in {
     # it doesn’t like the --disable-shared flag
     stdenv = super.stdenv;
   };
+
+  rhash = super.rhash.overrideAttrs (o: {
+    configureFlags = removeUnknownConfigureFlags o.configureFlags;
+  });
+
 }
