From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmarble: init at 1.3.0
Date: Sat, 27 Aug 2022 19:45:37 +0000
Message-ID: <188530.patch.13b381b4f3c9@nixpkgs.nixlore.dev>
In-Reply-To: <188530@nixpkgs.nixlore.dev>
References: <188530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188530/commits/13b381b4f3c990e03be2771fad860a840b7d93b4
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmarble/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/libmarble/default.nix

diff --git a/pkgs/development/libraries/libmarble/default.nix b/pkgs/development/libraries/libmarble/default.nix
new file mode 100644
index 000000000000..f20bfeac0912
--- /dev/null
+++ b/pkgs/development/libraries/libmarble/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, desktop-file-utils
+, fetchFromGitLab
+, glib
+, gobject-introspection
+, gtk3
+, meson
+, ninja
+, pkg-config
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libmarble";
+  version = "1.3.0";
+
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "raggesilver";
+    repo = "marble";
+    rev = "v${version}";
+    hash = "sha256-jAoRGE4fRJKj7J7gIfRVtvGBXh7pEDuc/NAEgCB3Pqo=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    glib
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    gtk3
+  ];
+
+  buildInputs = [
+    gtk3
+  ];
+
+  meta = {
+    description = "Paulo Queiroz's personal GTK 4 library";
+    homepage = "https://gitlab.com/raggesilver/marble";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ac6af8eda63..7f290de6ae82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19341,6 +19341,8 @@ with pkgs;
 
   liblxi = callPackage ../development/libraries/liblxi { };
 
+  libmarble = callPackage ../development/libraries/libmarble { };
+
   libmaxminddb = callPackage ../development/libraries/libmaxminddb { };
 
   libmcrypt = callPackage ../development/libraries/libmcrypt {};
