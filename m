From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkbashisms: Remove. Available in debian-devscripts
Date: Wed, 22 Jul 2020 18:57:38 +0000
Message-ID: <93665.patch.4220b919eb49@nixpkgs.nixlore.dev>
In-Reply-To: <93665@nixpkgs.nixlore.dev>
References: <93665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93665/commits/4220b919eb4988fafba0263f3cea51ba10b71f43
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version was out of date & confusingly emitted perl warnings about
itself along with warnings about the shell scripts it checked.  The
version in debian-devscripts is more recent & doesn't have this problem.
---
 .../tools/misc/checkbashisms/default.nix      | 26 -------------------
 pkgs/tools/misc/tlp/default.nix               |  4 +--
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/checkbashisms/default.nix

diff --git a/pkgs/development/tools/misc/checkbashisms/default.nix b/pkgs/development/tools/misc/checkbashisms/default.nix
deleted file mode 100644
index 86ac37ee4913..000000000000
--- a/pkgs/development/tools/misc/checkbashisms/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, fetchurl, perl }:
-stdenv.mkDerivation rec {
-  version = "2.0.0.2";
-  pname = "checkbashisms";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/checkbaskisms/${version}/checkbashisms";
-    sha256 = "1vm0yykkg58ja9ianfpm3mgrpah109gj33b41kl0jmmm11zip9jd";
-  };
-
-  buildInputs = [ perl ];
-
-  # The link returns directly the script. No need for unpacking
-  dontUnpack = true;
-
-  installPhase = ''
-    install -D -m755 $src $out/bin/checkbashisms
-  '';
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/checkbaskisms/";
-    description = "Check shell scripts for non-portable syntax";
-    license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index 5a467dd626da..68288c44aa4c 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
-, checkbashisms
 , coreutils
+, debian-devscripts
 , ethtool
 , fetchFromGitHub
 , gawk
@@ -68,7 +68,7 @@
   # XXX: This is disabled because it's basically just noise since upstream
   # itself does not seem to care about the zillion shellcheck errors.
   doCheck = false;
-  checkInputs = [ checkbashisms shellcheck ];
+  checkInputs = [ debian-devscripts shellcheck ];
   checkTarget = [ "checkall" ];
 
   postInstall = let
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c9c101da1a06..ebdef643634f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -69,7 +69,6 @@ mapAliases ({
   casperjs = throw "casperjs has been removed, it was abandoned by upstream and broken.";
   catfish = xfce.catfish; # added 2019-12-22
   cgmanager = throw "cgmanager was deprecated by lxc and therefore removed from nixpkgs."; # added 2020-06-05
-  checkbashism = checkbashisms; # added 2016-08-16
   cide = throw "deprecated in 2019-09-11: abandoned by upstream";
   cinepaint = throw "cinepaint has been removed from nixpkgs, as it was unmaintained"; # added 2019-12-10
   cifs_utils = cifs-utils; # added 2016-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 660f3bff9759..7cb64410187d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2743,8 +2743,6 @@ in
 
   chafa = callPackage ../tools/misc/chafa { };
 
-  checkbashisms = callPackage ../development/tools/misc/checkbashisms { };
-
   civetweb = callPackage ../development/libraries/civetweb { };
 
   ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
