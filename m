From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pop-launcher: init at 1.0.3
Date: Wed, 03 Nov 2021 10:31:01 +0000
Message-ID: <144411.patch.69043baca045@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/69043baca045cf3311465ca48dd0499ae5147ea8
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/pop-launcher/custom-base-path.patch  | 13 ++++++++
 .../gnome/core/pop-launcher/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/pop-launcher/custom-base-path.patch
 create mode 100644 pkgs/desktops/gnome/core/pop-launcher/default.nix

diff --git a/pkgs/desktops/gnome/core/pop-launcher/custom-base-path.patch b/pkgs/desktops/gnome/core/pop-launcher/custom-base-path.patch
new file mode 100644
index 000000000000..2f3e1fb6ab2a
--- /dev/null
+++ b/pkgs/desktops/gnome/core/pop-launcher/custom-base-path.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 433728e..065d328 100644
+--- a/Makefile
++++ b/Makefile
+@@ -2,7 +2,7 @@ TARGET = debug
+ DEBUG ?= 0
+ 
+ ifeq ($(DESTDIR),)
+-BASE_PATH = $(HOME)/.local
++BASE_PATH ?= $(HOME)/.local
+ LIB_PATH = $(BASE_PATH)/share
+ else
+ BASE_PATH = $(DESTDIR)/usr
diff --git a/pkgs/desktops/gnome/core/pop-launcher/default.nix b/pkgs/desktops/gnome/core/pop-launcher/default.nix
new file mode 100644
index 000000000000..5a3b6cf842f1
--- /dev/null
+++ b/pkgs/desktops/gnome/core/pop-launcher/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, rustPlatform, lib, pkg-config, openssl, gtk3 }:
+
+stdenv.mkDerivation rec {
+  pname = "pop-launcher";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "launcher";
+    rev = version;
+    sha256 = "sha256-eo/4ou9cW27IxS5C5l+KV6DU1gbe+Vbv9oVTTHPx0uI=";
+  };
+
+  patches = [ ./custom-base-path.patch ];
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-47s9tE2SImf8VhiKUXI4Kkk0ctamVktCKQsM8WpJOJM=";
+  };
+
+  nativeBuildInputs = [ pkg-config rustPlatform.cargoSetupHook rustPlatform.rust.cargo ];
+  buildInputs = [ openssl gtk3 ];
+
+  installFlags = [ "BASE_PATH=$(out)" ];
+
+  meta = with lib; {
+    description = "Modular IPC-based desktop launcher service for Pop!_OS";
+    maintainers = with maintainers; [ Enzime ];
+    license = licenses.mpl20;
+    homepage = "https://github.com/pop-os/launcher";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a44385824b5d..a4f2870b3812 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31240,6 +31240,8 @@ with pkgs;
 
   pop-control-center = callPackage ../desktops/gnome/core/pop-control-center { };
 
+  pop-launcher = callPackage ../desktops/gnome/core/pop-launcher { };
+
   latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
 
   gnome-themes-extra = gnome.gnome-themes-extra;
