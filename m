From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/62] clfswm: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:28:53 +0000
Message-ID: <106625.patch.e50c381c6b3c@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/e50c381c6b3c859ceb315824ebb0d166ff5eea38
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 9ae0e6633edb0ac53edaa6d3970b7cacc1db7834 by Joachim Fasting on 2016-03-18 (commited on 2016-03-19)

Also drop the module, which was not evaluated anymore since
e891e509466fb83f860c4c51199c9617e9b1ddc1 in 2016
---
 .../services/x11/window-managers/clfswm.nix   | 24 ---------
 .../window-managers/clfswm/default.nix        | 50 -------------------
 .../window-managers/clfswm/require-clx.patch  | 13 -----
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 89 deletions(-)
 delete mode 100644 nixos/modules/services/x11/window-managers/clfswm.nix
 delete mode 100644 pkgs/applications/window-managers/clfswm/default.nix
 delete mode 100644 pkgs/applications/window-managers/clfswm/require-clx.patch

diff --git a/nixos/modules/services/x11/window-managers/clfswm.nix b/nixos/modules/services/x11/window-managers/clfswm.nix
deleted file mode 100644
index 176c1f461271..000000000000
--- a/nixos/modules/services/x11/window-managers/clfswm.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.xserver.windowManager.clfswm;
-in
-
-{
-  options = {
-    services.xserver.windowManager.clfswm.enable = mkEnableOption "clfswm";
-  };
-
-  config = mkIf cfg.enable {
-    services.xserver.windowManager.session = singleton {
-      name = "clfswm";
-      start = ''
-        ${pkgs.clfswm}/bin/clfswm &
-        waitPID=$!
-      '';
-    };
-    environment.systemPackages = [ pkgs.clfswm ];
-  };
-}
diff --git a/pkgs/applications/window-managers/clfswm/default.nix b/pkgs/applications/window-managers/clfswm/default.nix
deleted file mode 100644
index e3864319f7bb..000000000000
--- a/pkgs/applications/window-managers/clfswm/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ stdenv, fetchgit, autoconf, sbcl, lispPackages, xdpyinfo, texinfo4
-, makeWrapper }:
-
-stdenv.mkDerivation {
-  name = "clfswm";
-
-  src = fetchgit {
-    url = "https://gitlab.common-lisp.net/clfswm/clfswm.git";
-    rev = "refs/heads/master";
-    sha256 = "0hynzh3a1zr719cxfb0k4cvh5lskzs616hwn7p942isyvhwzhynd";
-  };
-
-  buildInputs = [
-    texinfo4 makeWrapper autoconf
-    sbcl
-    lispPackages.clx
-    lispPackages.cl-ppcre
-    xdpyinfo
-  ];
-
-  patches = [ ./require-clx.patch ];
-
-  # Stripping destroys the generated SBCL image
-  dontStrip = true;
-
-  configurePhase = ''
-    substituteInPlace load.lisp --replace \
-      ";; (setf *contrib-dir* \"/usr/local/lib/clfswm/\")" \
-      "(setf *contrib-dir* \"$out/lib/clfswm/\")"
-  '';
-
-  installPhase = ''
-    mkdir -pv $out/bin
-    make DESTDIR=$out install
-
-    # Paths in the compressed image $out/bin/clfswm are not
-    # recognized by Nix. Add explicit reference here.
-    mkdir $out/nix-support
-    echo ${xdpyinfo} ${lispPackages.clx} ${lispPackages.cl-ppcre} > $out/nix-support/depends
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A(nother) Common Lisp FullScreen Window Manager";
-    homepage    = "https://common-lisp.net/project/clfswm/";
-    license     = licenses.gpl3;
-    maintainers = with maintainers; [ robgssp ];
-    platforms   = platforms.linux;
-    broken      = true;
-  };
-}
diff --git a/pkgs/applications/window-managers/clfswm/require-clx.patch b/pkgs/applications/window-managers/clfswm/require-clx.patch
deleted file mode 100644
index ae2234461d25..000000000000
--- a/pkgs/applications/window-managers/clfswm/require-clx.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/load.lisp b/load.lisp
-index c8c4cf0..8c9ca2e 100644
---- a/load.lisp
-+++ b/load.lisp
-@@ -111,6 +111,8 @@ from $XDG_CONFIG_HOME/clfswm/clfswmrc")
- ;;;------------------
- (load-info "Requiring CLX")
- 
-+(require 'clx)
-+
- ;;; Loading clisp dynamic module. This part needs clisp >= 2.50
- ;;#+(AND CLISP (not CLX))
- ;;(when (fboundp 'require)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6800abe2a2f8..f6cdb8f8bf0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20617,8 +20617,6 @@ in
     inherit (xorg) libSM;
   };
 
-  clfswm = callPackage ../applications/window-managers/clfswm { };
-
   clickshare-csc1 = callPackage ../applications/video/clickshare-csc1 { };
 
   cligh = python3Packages.callPackage ../development/tools/github/cligh {};
