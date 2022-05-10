From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libdap: drop
Date: Tue, 10 May 2022 20:40:55 +0000
Message-ID: <172383.patch.2b6ad306109d@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/2b6ad306109d108711219e9c5e9fa5e58ffdad40
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2020-08-15
---
 pkgs/development/libraries/libdap/default.nix | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/development/libraries/libdap/default.nix

diff --git a/pkgs/development/libraries/libdap/default.nix b/pkgs/development/libraries/libdap/default.nix
deleted file mode 100644
index 8eacd9706a88..000000000000
--- a/pkgs/development/libraries/libdap/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenv, fetchurl, bison, libuuid, curl, libxml2, flex }:
-
-stdenv.mkDerivation rec {
-  version = "3.20.6";
-  pname = "libdap";
-
-  nativeBuildInputs = [ bison flex ];
-  buildInputs = [ libuuid curl libxml2 ];
-
-  src = fetchurl {
-    url = "https://www.opendap.org/pub/source/${pname}-${version}.tar.gz";
-    sha256 = "0jn5bi8k2lq6mmrsw7r1r5aviyf8gb39b2iy20v4kpkj5napzk1m";
-  };
-
-  meta = with lib; {
-    description = "A C++ SDK which contains an implementation of DAP";
-    homepage = "https://www.opendap.org/software/libdap";
-    license = licenses.lgpl2;
-    maintainers = [ maintainers.bzizou ];
-    platforms = platforms.linux;
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 616a18d67cc3..5d5945f9ab86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18333,8 +18333,6 @@ with pkgs;
 
   libdaemon = callPackage ../development/libraries/libdaemon { };
 
-  libdap = callPackage ../development/libraries/libdap { };
-
   libdatrie = callPackage ../development/libraries/libdatrie { };
 
   libdazzle = callPackage ../development/libraries/libdazzle { };
