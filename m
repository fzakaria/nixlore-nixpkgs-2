From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "Merge pull request #229369 from markuskowa/add-libsomo-s"
Date: Mon, 15 May 2023 13:12:49 +0000
Message-ID: <232041.patch.26e68112909a@nixpkgs.nixlore.dev>
In-Reply-To: <232041@nixpkgs.nixlore.dev>
References: <232041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232041/commits/26e68112909a3bb6fca067122e81b3c4fe1c167c
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit caa013bd886f00717b8be6417ba221f6202ccbac, reversing
changes made to 42aaea3606d15132f158ea5058d1d3d9841a7773.
---
 .../libraries/libosmo-abis/default.nix        | 39 -------------------
 .../libraries/libosmo-netif/default.nix       | 37 ------------------
 .../libraries/libosmo-sccp/default.nix        | 38 ------------------
 pkgs/top-level/all-packages.nix               |  6 ---
 4 files changed, 120 deletions(-)
 delete mode 100644 pkgs/development/libraries/libosmo-abis/default.nix
 delete mode 100644 pkgs/development/libraries/libosmo-netif/default.nix
 delete mode 100644 pkgs/development/libraries/libosmo-sccp/default.nix

diff --git a/pkgs/development/libraries/libosmo-abis/default.nix b/pkgs/development/libraries/libosmo-abis/default.nix
deleted file mode 100644
index ee8b3c926614..000000000000
--- a/pkgs/development/libraries/libosmo-abis/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
-, libosmocore, ortp, bctoolbox
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libosmo-abis";
-  version = "1.4.0";
-
-  src = fetchgit {
-    url = "https://gitea.osmocom.org/osmocom/libosmo-abis";
-    rev = version;
-    sha256 = "sha256-RKJis0Ur3Y0LximNQl+hm6GENg8t2E1S++2c+63D2pQ=";
-  };
-
-  postPatch = ''
-    echo "${version}" > .tarball-version
-  '';
-
-  configureFlags = [ "--disable-dahdi" ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    libosmocore
-    ortp
-    bctoolbox
-  ];
-
-  meta = with lib; {
-    description = "GSM A-bis interface library";
-    homepage = "https://osmocom.org/projects/libosmo-abis";
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
-    license = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/development/libraries/libosmo-netif/default.nix b/pkgs/development/libraries/libosmo-netif/default.nix
deleted file mode 100644
index 8b1fd40d8dad..000000000000
--- a/pkgs/development/libraries/libosmo-netif/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
-, libosmocore, lksctp-tools
-}:
-
-
-stdenv.mkDerivation rec {
-  pname = "libosmo-netif";
-  version = "1.3.0";
-
-  src = fetchgit {
-    url = "https://gitea.osmocom.org/osmocom/libosmo-netif";
-    rev = version;
-    sha256 = "sha256-PhGi/6JVO8tXxzfGwEKUB/GdrgCJkqROo26TPU+O9Sg=";
-  };
-
-  postPatch = ''
-    echo "${version}" > .tarball-version
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    libosmocore
-    lksctp-tools
-  ];
-
-  meta = with lib; {
-    description = "Higher-layer GSM cellular communications protocol implementation";
-    homepage = "https://gitea.osmocom.org/osmocom/libosmo-netif";
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
-    license = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/development/libraries/libosmo-sccp/default.nix b/pkgs/development/libraries/libosmo-sccp/default.nix
deleted file mode 100644
index 0c3878101066..000000000000
--- a/pkgs/development/libraries/libosmo-sccp/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
-, libosmocore, libosmo-netif, lksctp-tools
-}:
-
-
-stdenv.mkDerivation rec {
-  pname = "libosmo-sccp";
-  version = "1.7.0";
-
-  src = fetchgit {
-    url = "https://gitea.osmocom.org/osmocom/libosmo-sccp";
-    rev = version;
-    sha256 = "sha256-ScJZke9iNmFc9XXqtRjb24ZzKfa5EYws5PDNhcZFb7U=";
-  };
-
-  postPatch = ''
-    echo "${version}" > .tarball-version
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    libosmocore
-    libosmo-netif
-    lksctp-tools
-  ];
-
-  meta = with lib; {
-    description = "Implementation of telecom signaling protocols and OsmoSTP";
-    homepage = "https://osmocom.org/projects/osmo-stp/wiki";
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
-    license = licenses.agpl3Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70d90c1358d5..f274ef641b31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22236,12 +22236,6 @@ with pkgs;
 
   libosmo-sccp = callPackage ../servers/osmocom/libosmo-sccp { };
 
-  libosmo-abis = callPackage ../development/libraries/libosmo-abis { };
-
-  libosmo-netif = callPackage ../development/libraries/libosmo-netif { };
-
-  libosmo-sccp = callPackage ../development/libraries/libosmo-sccp { };
-
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
   libotr = callPackage ../development/libraries/libotr { };
