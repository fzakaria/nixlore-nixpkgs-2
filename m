From: "Michael Auchter" <a@phire.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiprompt-gtk-py: init at unstable-2022-06-17
Date: Sat, 25 Jun 2022 14:24:20 +0000
Message-ID: <179022.patch.98f138bd0a84@nixpkgs.nixlore.dev>
In-Reply-To: <179022@nixpkgs.nixlore.dev>
References: <179022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179022/commits/98f138bd0a84c66ad3bd6df2ae814bda121adc96
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/hiprompt-gtk-py/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/tools/security/hiprompt-gtk-py/default.nix

diff --git a/pkgs/tools/security/hiprompt-gtk-py/default.nix b/pkgs/tools/security/hiprompt-gtk-py/default.nix
new file mode 100644
index 000000000000..e0fce5959425
--- /dev/null
+++ b/pkgs/tools/security/hiprompt-gtk-py/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, desktop-file-utils
+, glib
+, gobject-introspection
+, gtk3
+, gtk-layer-shell
+, meson
+, ninja
+, pkg-config
+, python3
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hiprompt-gtk-py";
+  version = "unstable-2022-06-17";
+
+  src = fetchFromSourcehut {
+    name = pname + "-src";
+    owner = "~sircmpwn";
+    repo = pname;
+    rev = "f74499302bdd6558d4644c25e15c9b5c482270ea";
+    hash = "sha256-/vYg7q4ZVakJ0BeULxJWXnBYb75tkgVVXbHYwnN6dZ4=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    glib
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gobject-introspection
+    gtk3
+    gtk-layer-shell
+    (python3.withPackages (pp: with pp; [
+      pygobject3
+    ]))
+  ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/hiprompt-gtk-py";
+    description = "A GTK+ Himitsu prompter for Wayland";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ auchter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7829b4c0156..1163aa158dc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2411,6 +2411,8 @@ with pkgs;
 
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
+  hiprompt-gtk-py = callPackage ../tools/security/hiprompt-gtk-py { };
+
   hostctl = callPackage ../tools/system/hostctl { };
 
   hp2p = callPackage ../tools/networking/hp2p { };
