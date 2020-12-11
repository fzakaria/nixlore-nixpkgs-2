From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/62] gnokii: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:28:59 +0000
Message-ID: <106625.patch.3ad9526096ef@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/3ad9526096eff6dbdd5324491708243184ac4593
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 96cf58abf4647a272eb3aa5906ca4d3eefd51522 by xeji on 2018-04-10 (commited on 2018-04-12)
---
 pkgs/tools/misc/gnokii/default.nix | 26 --------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/tools/misc/gnokii/default.nix

diff --git a/pkgs/tools/misc/gnokii/default.nix b/pkgs/tools/misc/gnokii/default.nix
deleted file mode 100644
index 25c316661917..000000000000
--- a/pkgs/tools/misc/gnokii/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchurl, intltool, perl, gettext, libusb-compat-0_1, pkgconfig, bluez
-, readline, pcsclite, libical, gtk2, glib, libXpm }:
-
-stdenv.mkDerivation rec {
-  pname = "gnokii";
-  version = "0.6.31";
-
-  src = fetchurl {
-    sha256 = "0sjjhm40662bj6j0jh3sd25b8nww54nirpwamz618rg6pb5hjwm8";
-    url = "https://www.gnokii.org/download/gnokii/${pname}-${version}.tar.gz";
-  };
-
-  buildInputs = [
-    perl intltool gettext libusb-compat-0_1
-    glib gtk2 pkgconfig bluez readline
-    libXpm pcsclite libical
-  ];
-
-  meta = {
-    description = "Cellphone tool";
-    homepage = "http://www.gnokii.org";
-    maintainers = [ stdenv.lib.maintainers.raskin ];
-    platforms = stdenv.lib.platforms.linux;
-    broken = true; # 2018-04-10
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5631d551517..e8db06f25bee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4259,8 +4259,6 @@ in
     gegl = gegl_0_4;
   };
 
-  gnokii = callPackage ../tools/misc/gnokii { };
-
   gnuapl = callPackage ../development/interpreters/gnu-apl { };
 
   gnu-cobol = callPackage ../development/compilers/gnu-cobol { };
