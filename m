From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] ilixi: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:46:56 +0000
Message-ID: <167027.patch.03a6a8c2accb@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/03a6a8c2accb78a1a6a402a76052ef531aa75643
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit f6d4d5907ec6f1dafff3b14d262f16f96f8ed6a0 by Bjørn Forsman on 2014-09-13 (commited on 2014-09-13)
---
 pkgs/development/libraries/ilixi/default.nix | 35 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/libraries/ilixi/default.nix

diff --git a/pkgs/development/libraries/ilixi/default.nix b/pkgs/development/libraries/ilixi/default.nix
deleted file mode 100644
index 385baaaf10df..000000000000
--- a/pkgs/development/libraries/ilixi/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, directfb, libsigcxx, libxml2, fontconfig }:
-
-# TODO: optional deps: baresip, FusionDale, FusionSound, SaWMan, doxygen,
-# Reflex, Wnn, NLS
-
-stdenv.mkDerivation rec {
-  pname = "ilixi";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "ilixi";
-    repo = "ilixi";
-    rev = version;
-    sha256 = "05h862r9mhis26v8yf967n86qf8y1gdgfzhbqfsr6pjw1k3v3wdr";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ directfb libsigcxx libxml2 fontconfig ];
-
-  configureFlags = [
-    "--enable-log-debug"
-    "--enable-debug"
-    "--enable-trace"
-    "--with-examples"
-  ];
-
-  meta = with lib; {
-    description = "Lightweight C++ GUI toolkit for embedded Linux systems";
-    homepage = "https://github.com/ilixi/ilixi";
-    license = licenses.lgpl3;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-    broken = true; # broken by the directfb 1.6.3 -> 1.7.6 update
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a00a8e2164b..73327a714a1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17611,8 +17611,6 @@ with pkgs;
 
   ilbc = callPackage ../development/libraries/ilbc { };
 
-  ilixi = callPackage ../development/libraries/ilixi { };
-
   ilmbase = callPackage ../development/libraries/ilmbase { };
 
   imgui = callPackage ../development/libraries/imgui { };
