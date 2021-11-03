From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pop-shell-shortcuts: init at unstable-2021-10-02
Date: Wed, 03 Nov 2021 10:31:02 +0000
Message-ID: <144411.patch.23df5f564724@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/23df5f56472414b00582fba0281021da6951fc7a
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/pop-shell-shortcuts/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/pop-shell-shortcuts/default.nix

diff --git a/pkgs/desktops/gnome/core/pop-shell-shortcuts/default.nix b/pkgs/desktops/gnome/core/pop-shell-shortcuts/default.nix
new file mode 100644
index 000000000000..27154c37c9b9
--- /dev/null
+++ b/pkgs/desktops/gnome/core/pop-shell-shortcuts/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, pkg-config, gtk3 }:
+
+stdenv.mkDerivation rec {
+  pname = "pop-shell-shortcuts";
+  version = "unstable-2021-10-02";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "shell-shortcuts";
+    rev = "005f76c8e59d924a7edb59a2d08030d439b7fd45";
+    sha256 = "sha256-/o6sQ/EieIbZrD7p1dwYOQ+uBsk+zf3vjnPXOcD890Q=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-SySh4/xjP+KnuL3x+IFQUyLgpI3hyshi3h8L5m5ZXOk=";
+  };
+
+  nativeBuildInputs = [ pkg-config rustPlatform.cargoSetupHook rustPlatform.rust.cargo ];
+  buildInputs = [ gtk3 ];
+
+  installFlags = [ "prefix=$(out)" "DESTDIR=" ];
+
+  meta = with lib; {
+    description = "Application for displaying and demoing Pop Shell shortcuts";
+    license = licenses.gpl3Only;
+    homepage = "https://github.com/pop-os/shell-shortcuts";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Enzime ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4f2870b3812..149729dc8940 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31242,6 +31242,8 @@ with pkgs;
 
   pop-launcher = callPackage ../desktops/gnome/core/pop-launcher { };
 
+  pop-shell-shortcuts = callPackage ../desktops/gnome/core/pop-shell-shortcuts { };
+
   latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
 
   gnome-themes-extra = gnome.gnome-themes-extra;
