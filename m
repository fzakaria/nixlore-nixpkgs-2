From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Cleanup
Date: Sun, 17 Apr 2022 14:22:40 +0000
Message-ID: <169055.patch.fd35f55492e8@nixpkgs.nixlore.dev>
In-Reply-To: <169055@nixpkgs.nixlore.dev>
References: <169055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169055/commits/fd35f55492e877f962ccb9f87c4b88b5948a8436
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/maui/default.nix              | 10 ++--
 pkgs/desktops/maui/maui-shell.nix           | 29 -----------
 pkgs/desktops/maui/mauikit-filebrowsing.nix | 56 ---------------------
 pkgs/desktops/maui/mauikit.nix              | 38 --------------
 4 files changed, 5 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/desktops/maui/maui-shell.nix
 delete mode 100644 pkgs/desktops/maui/mauikit-filebrowsing.nix
 delete mode 100644 pkgs/desktops/maui/mauikit.nix

diff --git a/pkgs/desktops/maui/default.nix b/pkgs/desktops/maui/default.nix
index 7033dde8ebb3..b2ad418ed36a 100644
--- a/pkgs/desktops/maui/default.nix
+++ b/pkgs/desktops/maui/default.nix
@@ -43,11 +43,11 @@ mkDerivation rec {
   #    --prefix QML2_IMPORT_PATH : "$QML2_IMPORT_PATH"
   #'';
 
-  preFixup = ''
-    gapsWrapperArgs+=(
-      --set QT_QPA_PLATFORM "xcb"
-    )
-  '';
+  #preFixup = ''
+  #  qtWrapperArgs+=(
+  #    --set QT_QPA_PLATFORM "xcb"
+  #  )
+  #'';
 
   enableParallelBuilding = true;
 }
diff --git a/pkgs/desktops/maui/maui-shell.nix b/pkgs/desktops/maui/maui-shell.nix
deleted file mode 100644
index 062693e8ab64..000000000000
--- a/pkgs/desktops/maui/maui-shell.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-nixpkgs = import <nixpkgs> {};
-
-inherit (nixpkgs) libsForQt5 pkgs stdenv lib polkit;
-
-mkDerivation rec {
-  pname = "maui-shell";
-  version = "0.5.0";
-
-  src = builtins.fetchGit {
-    url = "https://github.com/Nitrux/maui-shell.git";
-    ref = "refs/tags/v${version}";
-    rev = "61ae7f296097700359efc96ad91b7d984434c543";
-  };
-
-  nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
-
-  buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full 
-      libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio 
-      libsForQt5.krunner libsForQt5.kactivities 
-      libsForQt5.kwayland libsForQt5.prison libsForQt5.kpackage libsForQt5.knotifyconfig libsForQt5.kidletime 
-      libsForQt5.kpeople libsForQt5.kdesu libsForQt5.kactivities-stats
-      libsForQt5.ktexteditor libsForQt5.kinit libsForQt5.kunitconversion
-      libsForQt5.kitemmodels libsForQt5.phonon libsForQt5.polkit-qt libsForQt5.kauth
-      libsForQt5.polkit-kde-agent polkit libsForQt5.mauikit libsForQt5.mauikit-filebrowsing
-  ];
-
-  enableParallelBuilding = true;
-};
-
diff --git a/pkgs/desktops/maui/mauikit-filebrowsing.nix b/pkgs/desktops/maui/mauikit-filebrowsing.nix
deleted file mode 100644
index 5a5ffd384f8e..000000000000
--- a/pkgs/desktops/maui/mauikit-filebrowsing.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-let
-  nixpkgs = import <nixpkgs> {};
-
-  inherit (nixpkgs) libsForQt5 pkgs;
-
-  mauikit = libsForQt5.mkDerivation rec {
-    pname = "mauikit";
-    version = "2.1.1";
-
-    src = builtins.fetchGit {
-      url = "https://invent.kde.org/maui/mauikit.git";
-      ref = "refs/tags/v${version}";
-      rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
-    };
-
-    nativeBuildInputs = with pkgs; [ cmake ];
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
-
-    enableParallelBuilding = true;
-  };
-
-  mauikit-filebrowsing = libsForQt5.mkDerivation rec {
-    pname = "mauikit-filebrowsing";
-    version = "2.1.1";
-
-    src = builtins.fetchGit {
-      url = "https://invent.kde.org/maui/mauikit-filebrowsing.git";
-      ref = "refs/tags/v${version}";
-      rev = "aca5421777b2c49e221ceddc8afc6e8e52a40318";
-    };
-
-    nativeBuildInputs = with pkgs; [ cmake ];
-
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit ];
-
-    enableParallelBuilding = true;
-  };
-
-  mau-shell = libsForQt5.mkDerivation rec {
-    pname = "maui-shell";
-    version = "0.5.0";
-
-    src = builtins.fetchGit {
-      url = "https://github.com/Nitrux/maui-shell.git";
-      ref = "refs/tags/v${version}";
-      rev = "61ae7f296097700359efc96ad91b7d984434c543";
-    };
-
-    nativeBuildInputs = with pkgs; [ cmake ];
-
-    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit mauikit-filebrowsing ];
-
-    enableParallelBuilding = true;
-  };
-
-in maui-shell
diff --git a/pkgs/desktops/maui/mauikit.nix b/pkgs/desktops/maui/mauikit.nix
deleted file mode 100644
index 8c2581ae3278..000000000000
--- a/pkgs/desktops/maui/mauikit.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-#{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, pkg-config, git
-#, flex, ripgrep, gettext }:
-
-with import <nixpkgs> {};
-
-libsForQt5.mkDerivation rec {
-  pname = "mauikit";
-  version = "2.1.1";
-
-  src = builtins.fetchGit {
-    url = "https://invent.kde.org/maui/mauikit.git";
-    ref = "refs/tags/v${version}";
-    rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
-  };
-
-  nativeBuildInputs = with pkgs; [ cmake ];
-#dontUseCmakeConfigure = true;
-  buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
-
-  #dontWrapQtApps = true;
-  enableParallelBuilding = true;
-  
-  #cmakeFlags = [ ];
-
-  meta = with lib; {
-    description = "Implements the Stellar Consensus Protocol, a federated consensus protocol";
-    longDescription = ''
-      Stellar-core is the backbone of the Stellar network. It maintains a
-      local copy of the ledger, communicating and staying in sync with other
-      instances of stellar-core on the network. Optionally, stellar-core can
-      store historical records of the ledger and participate in consensus.
-    '';
-    homepage = "https://www.stellar.org/";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ ];
-    license = licenses.asl20;
-  };
-}
