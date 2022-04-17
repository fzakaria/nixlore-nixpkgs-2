From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Another try
Date: Sun, 17 Apr 2022 14:22:38 +0000
Message-ID: <169055.patch.704d56ad310a@nixpkgs.nixlore.dev>
In-Reply-To: <169055@nixpkgs.nixlore.dev>
References: <169055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169055/commits/704d56ad310afd19c68827f35f5e49d7e5bd3c99
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/maui/maui-shell.nix           | 64 +++++++++++++++++++++
 pkgs/desktops/maui/mauikit-filebrowsing.nix | 56 ++++++++++++++++++
 pkgs/desktops/maui/mauikit.nix              | 38 ++++++++++++
 3 files changed, 158 insertions(+)
 create mode 100644 pkgs/desktops/maui/maui-shell.nix
 create mode 100644 pkgs/desktops/maui/mauikit-filebrowsing.nix
 create mode 100644 pkgs/desktops/maui/mauikit.nix

diff --git a/pkgs/desktops/maui/maui-shell.nix b/pkgs/desktops/maui/maui-shell.nix
new file mode 100644
index 000000000000..db1a88426fbe
--- /dev/null
+++ b/pkgs/desktops/maui/maui-shell.nix
@@ -0,0 +1,64 @@
+let
+  nixpkgs = import <nixpkgs> {};
+
+  inherit (nixpkgs) libsForQt5 pkgs stdenv lib polkit;
+/*
+  mauikit = stdenv.mkDerivation rec {
+    pname = "mauikit";
+    version = "2.1.1";
+
+    src = builtins.fetchGit {
+      url = "https://invent.kde.org/maui/mauikit.git";
+      ref = "refs/tags/v${version}";
+      rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
+
+    enableParallelBuilding = true;
+  };
+
+  mauikit-filebrowsing = stdenv.mkDerivation rec {
+    pname = "mauikit-filebrowsing";
+    version = "2.1.1";
+
+    src = builtins.fetchGit {
+      url = "https://invent.kde.org/maui/mauikit-filebrowsing.git";
+      ref = "refs/tags/v${version}";
+      rev = "aca5421777b2c49e221ceddc8afc6e8e52a40318";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
+
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit ];
+
+    enableParallelBuilding = true;
+  };
+*/
+  maui-shell = mkDerivation rec {
+    pname = "maui-shell";
+    version = "0.5.0";
+
+    src = builtins.fetchGit {
+      url = "https://github.com/Nitrux/maui-shell.git";
+      ref = "refs/tags/v${version}";
+      rev = "61ae7f296097700359efc96ad91b7d984434c543";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake libsForQt5.wrapQtAppsHook ];
+
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full 
+      libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio 
+      libsForQt5.krunner libsForQt5.kactivities 
+      libsForQt5.kwayland libsForQt5.prison libsForQt5.kpackage libsForQt5.knotifyconfig libsForQt5.kidletime 
+      libsForQt5.kpeople libsForQt5.kdesu libsForQt5.kactivities-stats
+      libsForQt5.ktexteditor libsForQt5.kinit libsForQt5.kunitconversion
+      libsForQt5.kitemmodels libsForQt5.phonon libsForQt5.polkit-qt libsForQt5.kauth
+      libsForQt5.polkit-kde-agent polkit libsForQt5.mauikit libsForQt5.mauikit-filebrowsing
+    ];
+
+    enableParallelBuilding = true;
+  };
+
+in maui-shell
diff --git a/pkgs/desktops/maui/mauikit-filebrowsing.nix b/pkgs/desktops/maui/mauikit-filebrowsing.nix
new file mode 100644
index 000000000000..5a5ffd384f8e
--- /dev/null
+++ b/pkgs/desktops/maui/mauikit-filebrowsing.nix
@@ -0,0 +1,56 @@
+let
+  nixpkgs = import <nixpkgs> {};
+
+  inherit (nixpkgs) libsForQt5 pkgs;
+
+  mauikit = libsForQt5.mkDerivation rec {
+    pname = "mauikit";
+    version = "2.1.1";
+
+    src = builtins.fetchGit {
+      url = "https://invent.kde.org/maui/mauikit.git";
+      ref = "refs/tags/v${version}";
+      rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake ];
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
+
+    enableParallelBuilding = true;
+  };
+
+  mauikit-filebrowsing = libsForQt5.mkDerivation rec {
+    pname = "mauikit-filebrowsing";
+    version = "2.1.1";
+
+    src = builtins.fetchGit {
+      url = "https://invent.kde.org/maui/mauikit-filebrowsing.git";
+      ref = "refs/tags/v${version}";
+      rev = "aca5421777b2c49e221ceddc8afc6e8e52a40318";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake ];
+
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit ];
+
+    enableParallelBuilding = true;
+  };
+
+  mau-shell = libsForQt5.mkDerivation rec {
+    pname = "maui-shell";
+    version = "0.5.0";
+
+    src = builtins.fetchGit {
+      url = "https://github.com/Nitrux/maui-shell.git";
+      ref = "refs/tags/v${version}";
+      rev = "61ae7f296097700359efc96ad91b7d984434c543";
+    };
+
+    nativeBuildInputs = with pkgs; [ cmake ];
+
+    buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n libsForQt5.kio mauikit mauikit-filebrowsing ];
+
+    enableParallelBuilding = true;
+  };
+
+in maui-shell
diff --git a/pkgs/desktops/maui/mauikit.nix b/pkgs/desktops/maui/mauikit.nix
new file mode 100644
index 000000000000..8c2581ae3278
--- /dev/null
+++ b/pkgs/desktops/maui/mauikit.nix
@@ -0,0 +1,38 @@
+#{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, pkg-config, git
+#, flex, ripgrep, gettext }:
+
+with import <nixpkgs> {};
+
+libsForQt5.mkDerivation rec {
+  pname = "mauikit";
+  version = "2.1.1";
+
+  src = builtins.fetchGit {
+    url = "https://invent.kde.org/maui/mauikit.git";
+    ref = "refs/tags/v${version}";
+    rev = "6cdccd562f657e6c397e0eddbadaf3a6be395603";
+  };
+
+  nativeBuildInputs = with pkgs; [ cmake ];
+#dontUseCmakeConfigure = true;
+  buildInputs = with pkgs; [ extra-cmake-modules libsForQt5.kwindowsystem qt5.full libsForQt5.kconfig libsForQt5.knotifications libsForQt5.ki18n ];
+
+  #dontWrapQtApps = true;
+  enableParallelBuilding = true;
+  
+  #cmakeFlags = [ ];
+
+  meta = with lib; {
+    description = "Implements the Stellar Consensus Protocol, a federated consensus protocol";
+    longDescription = ''
+      Stellar-core is the backbone of the Stellar network. It maintains a
+      local copy of the ledger, communicating and staying in sync with other
+      instances of stellar-core on the network. Optionally, stellar-core can
+      store historical records of the ledger and participate in consensus.
+    '';
+    homepage = "https://www.stellar.org/";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ ];
+    license = licenses.asl20;
+  };
+}
