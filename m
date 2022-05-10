From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] neopg: drop
Date: Tue, 10 May 2022 20:40:54 +0000
Message-ID: <172383.patch.e8e6743b280a@nixpkgs.nixlore.dev>
In-Reply-To: <172383@nixpkgs.nixlore.dev>
References: <172383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172383/commits/e8e6743b280a33e1538bfa719d39fd93e42ab701
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since 2020-11-30
---
 pkgs/tools/security/neopg/default.nix | 49 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 51 deletions(-)
 delete mode 100644 pkgs/tools/security/neopg/default.nix

diff --git a/pkgs/tools/security/neopg/default.nix b/pkgs/tools/security/neopg/default.nix
deleted file mode 100644
index e39be14475ef..000000000000
--- a/pkgs/tools/security/neopg/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, cmake
-, sqlite
-, botan2
-, boost
-, curl
-, gettext
-, pkg-config
-, libusb1
-, gnutls }:
-
-stdenv.mkDerivation rec {
-  pname = "neopg";
-  version = "0.0.6";
-
-  src = fetchFromGitHub {
-    owner = "das-labor";
-    repo = "neopg";
-    rev = "v${version}";
-    sha256 = "15xp5w046ix59cfrhh8ka4camr0d8qqw643g184sqrcqwpk7nbrx";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [  cmake gettext pkg-config ];
-
-  buildInputs = [ sqlite botan2 boost curl libusb1 gnutls ];
-
-  doCheck = true;
-  checkTarget = "test";
-  dontUseCmakeBuildDir = true;
-
-  preCheck = ''
-    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$(pwd)/3rdparty/googletest/googletest:$(pwd)/neopg
-  '';
-
-  meta = with lib; {
-    homepage = "https://neopg.io/";
-    description = "Modern replacement for GnuPG 2";
-    license = licenses.gpl3;
-    longDescription = ''
-      NeoPG starts as an opiniated fork of GnuPG 2 to clean up the code and make it easier to develop.
-      It is written in C++11.
-    '';
-    maintainers = with maintainers; [ erictapen ];
-    platforms = platforms.linux;
-    broken = true; # fails to build with recent versions of botan. https://github.com/das-labor/neopg/issues/98
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e92bb503790..616a18d67cc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8533,8 +8533,6 @@ with pkgs;
 
   ndisc6 = callPackage ../tools/networking/ndisc6 { };
 
-  neopg = callPackage ../tools/security/neopg { };
-
   netboot = callPackage ../tools/networking/netboot {};
 
   netbootxyz-efi = callPackage ../tools/misc/netbootxyz-efi { };
