From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/39] gnokii: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:46:52 +0000
Message-ID: <167027.patch.42d49fd75deb@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/42d49fd75debe7e640a279fdc2b9d29af59083e3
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
index 82bc79a77fdb..000000000000
--- a/pkgs/tools/misc/gnokii/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchurl, intltool, perl, gettext, libusb-compat-0_1, pkg-config, bluez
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
-    glib gtk2 pkg-config bluez readline
-    libXpm pcsclite libical
-  ];
-
-  meta = {
-    description = "Cellphone tool";
-    homepage = "https://www.gnokii.org";
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-    broken = true; # 2018-04-10
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 074175ceb95f..cd3e9edf235f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6140,8 +6140,6 @@ with pkgs;
 
   gnome-randr = callPackage ../tools/wayland/gnome-randr { };
 
-  gnokii = callPackage ../tools/misc/gnokii { };
-
   gnuapl = callPackage ../development/interpreters/gnu-apl { };
 
   gnu-shepherd = callPackage ../misc/gnu-shepherd { };
