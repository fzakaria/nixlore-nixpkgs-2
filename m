From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/62] ori: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:34 +0000
Message-ID: <106625.patch.dd0d0185f032@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/dd0d0185f0329254d548be787a0fa417cde324b6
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
index 9f00a7f2133a..000000000000
--- a/pkgs/tools/backup/ori/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, boost, pkgconfig, scons, util-linux, fuse, libevent, openssl, zlib }:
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
-    boost pkgconfig scons util-linux fuse libevent openssl zlib
-  ];
-
-  buildPhase = ''
-    scons PREFIX=$out WITH_ORILOCAL=1 install
-  '';
-
-  installPhase = ":";
-
-  meta = with stdenv.lib; {
-    description = "A secure distributed file system";
-    homepage = "http://ori.scs.stanford.edu/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    broken = true; # 2018-04-11
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cabec5b2bad7..a960dcdeabe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2814,8 +2814,6 @@ in
 
   byzanz = callPackage ../applications/video/byzanz {};
 
-  ori = callPackage ../tools/backup/ori { };
-
   anydesk = callPackage ../applications/networking/remote/anydesk { };
 
   atool = callPackage ../tools/archivers/atool { };
