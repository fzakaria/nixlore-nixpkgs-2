From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] feedbackd: init at v0.0.0+git20200420
Date: Sun, 24 May 2020 10:51:36 +0000
Message-ID: <88767.patch.7da854cc91ed@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/7da854cc91ed78f69d27f1e5737c8bdae97a87b7
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix | 56 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/misc/feedbackd/default.nix

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
new file mode 100644
index 000000000000..25d26a8056e9
--- /dev/null
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkgconfig
+, cmake
+, wrapGAppsHook
+, glib
+, gsound
+, libgudev
+, json-glib
+, vala
+, gobject-introspection
+}:
+
+stdenv.mkDerivation rec {
+  pname = "feedbackd";
+  version = "v0.0.0+git20200420";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "fd5e63c0a0c1b9296249d517c6849402a3a3ca10";
+    sha256 = "0glzc284wbvwvax52lp6sqr4whhpbqrkn8isidlqz1yrag3phfv9";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkgconfig
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gsound
+    libgudev
+    json-glib
+    vala
+    gobject-introspection
+  ];
+
+  configurePhase = "meson build --prefix=$out";
+  buildPhase = "ninja -C build";
+  installPhase = "ninja -C build install";
+
+  meta = with stdenv.lib; {
+    description = "A daemon to provide haptic (and later more) feedback on events";
+    homepage = https://source.puri.sm/Librem5/feedbackd;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ masipcat ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a2e3a2cf4c9..d8ce93d9088b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10398,6 +10398,8 @@ in
 
   fedpkg = pythonPackages.callPackage ../development/tools/fedpkg { };
 
+  feedbackd = callPackage ../applications/misc/feedbackd { };
+
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
