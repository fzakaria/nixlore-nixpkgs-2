From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phog: init at 0.1.3
Date: Thu, 24 Aug 2023 22:18:57 +0000
Message-ID: <251249.patch.b5eaa8dd4c9f@nixpkgs.nixlore.dev>
In-Reply-To: <251249@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249/commits/b5eaa8dd4c9fb9251a903a3c8d42b6718b23c645
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/phog/default.nix         | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/display-managers/phog/default.nix

diff --git a/pkgs/applications/display-managers/phog/default.nix b/pkgs/applications/display-managers/phog/default.nix
new file mode 100644
index 0000000000000..42fe7e1f2f039
--- /dev/null
+++ b/pkgs/applications/display-managers/phog/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkgconfig
+, gcr
+, glib
+, gnome-desktop
+, gtk3
+, libgudev
+, libjson
+, json-glib
+, libhandy
+, networkmanager
+, linux-pam
+, systemd
+, upower
+, wayland
+, libxkbcommon
+, python3
+, phoc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "phog";
+  version = "0.1.3";
+
+  src = fetchFromGitLab {
+    owner = "mobian1";
+    repo = "phog";
+    rev = version;
+    hash = "sha256-zny1FUYKwVXVSBGTh8AFVtMBS7dWZHTKO2gkPNPSL2M=";
+  };
+
+  # post_install is not passed two arguments, only one, so this doesn't work.
+  # This is probably a leftover from phosh/phog fork.
+  postPatch = ''
+    patchShebangs build-aux/post_install.py
+  '';
+
+  # DESTDIR needs to be set, but empty, in order to allow the post_install.py
+  # script to execute and not cause meson to crash
+  DESTDIR = "";
+
+  mesonFlags = [ "-Dcompositor=${phoc}/bin/phoc" ];
+
+  buildInputs = [
+    gcr
+    glib
+    gnome-desktop
+    gtk3
+    libgudev
+    libjson
+    json-glib
+    libhandy
+    networkmanager
+    linux-pam
+    systemd
+    upower
+    wayland
+    libxkbcommon
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    python3
+  ];
+
+  meta = with lib; {
+    description = "Greetd-compatible greeter for mobile phones";
+    homepage = "https://gitlab.com/mobian1/phog/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ matthewcroughan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e00fbc33de82f..c2b97e8d3b355 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6136,6 +6136,8 @@ with pkgs;
 
   phd2 = callPackage ../applications/science/astronomy/phd2 { };
 
+  phog = callPackage ../applications/display-managers/phog { };
+
   phoronix-test-suite = callPackage ../tools/misc/phoronix-test-suite { };
 
   photon = callPackage ../tools/networking/photon { };
