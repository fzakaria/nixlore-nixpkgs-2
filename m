From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] meo: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:47:01 +0000
Message-ID: <167027.patch.d0063f803c07@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/d0063f803c0756d50b16a98527b8c1e80cd6f79c
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 5aa4b1994629ed0701b8b6d6e094da9d7d912721 by Linus Heckemann on 2019-10-07 (commited on 2019-10-08)
---
 pkgs/tools/security/meo/default.nix | 36 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 ----
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/tools/security/meo/default.nix

diff --git a/pkgs/tools/security/meo/default.nix b/pkgs/tools/security/meo/default.nix
deleted file mode 100644
index 491bef3e0543..000000000000
--- a/pkgs/tools/security/meo/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchhg, openssl, pcre-cpp, qt4, boost, pkcs11helper }:
-
-stdenv.mkDerivation {
-  pname = "meo";
-  version = "unstable-2012-11-13";
-
-  src = fetchhg {
-    url = "http://oss.stamfest.net/hg/meo";
-    rev = "b48e5f16cff8";
-    sha256 = "0ifg7y28s89i9gwda6fyj1jbrykbcvq8bf1m6rxmdcv5afi3arbq";
-  };
-
-  buildFlags = [ "QMAKE=qmake" ];
-
-  buildInputs = [ openssl pcre-cpp qt4 boost pkcs11helper ];
-
-  preConfigure = ''
-    sed -i s,-mt$,, meo-gui/meo-gui.pro
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp tools/{meo,p11} $out/bin
-    cp meo-gui/meo-gui $out/bin
-    cp meo-gui/meo-gui $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "http://oss.stamfest.net/wordpress/meo-multiple-eyepairs-only";
-    description = "Tools to use cryptography for things like four-eyes principles";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ viric ];
-    platforms = platforms.linux;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d144b1a9953..1a4a777d3ab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7956,10 +7956,6 @@ with pkgs;
 
   memtest86plus = callPackage ../tools/misc/memtest86+ { };
 
-  meo = callPackage ../tools/security/meo {
-    boost = boost155;
-  };
-
   mbutil = python3Packages.callPackage ../applications/misc/mbutil { };
 
   mc = callPackage ../tools/misc/mc {
