From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] ori: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:47:11 +0000
Message-ID: <167027.patch.148b8f1543cb@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/148b8f1543cb5bde3fbf9b5f10eaffdd12036a00
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 8146cf699a94ad57944deefc0b5b1a687068958f by xeji on 2018-04-11 (commited on 2018-04-12)
---
 pkgs/tools/backup/ori/default.nix | 29 -----------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/tools/backup/ori/default.nix

diff --git a/pkgs/tools/backup/ori/default.nix b/pkgs/tools/backup/ori/default.nix
deleted file mode 100644
index 01da407695a4..000000000000
--- a/pkgs/tools/backup/ori/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchurl, boost, pkg-config, scons, util-linux, fuse, libevent, openssl, zlib }:
-
-stdenv.mkDerivation {
-  version = "0.8.1";
-  pname = "ori";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/orifs/ori/downloads/ori-0.8.1.tar.xz";
-    sha256 = "8ce1a3dfbb6d1538885e993616bdfe71be44711d48f7f6798ff6bc0a39b3deca";
-  };
-
-  buildInputs = [
-    boost pkg-config scons util-linux fuse libevent openssl zlib
-  ];
-
-  buildPhase = ''
-    scons PREFIX=$out WITH_ORILOCAL=1 install
-  '';
-
-  dontInstall = true;
-
-  meta = with lib; {
-    description = "A secure distributed file system";
-    homepage = "http://ori.scs.stanford.edu/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    broken = true; # 2018-04-11
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08bfb6dc4c78..35655577e66f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4136,8 +4136,6 @@ with pkgs;
 
   byzanz = callPackage ../applications/video/byzanz {};
 
-  ori = callPackage ../tools/backup/ori { };
-
   anydesk = callPackage ../applications/networking/remote/anydesk { };
 
   anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
