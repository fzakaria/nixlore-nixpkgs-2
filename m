From: "Sam Parkinson" <sam@sam.today>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] damask: init at 0.1.3
Date: Sat, 18 Feb 2023 09:57:07 +0000
Message-ID: <216932.patch.5939243f8180@nixpkgs.nixlore.dev>
In-Reply-To: <216932@nixpkgs.nixlore.dev>
References: <216932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216932/commits/5939243f8180a8d3e3a4a2fea392ed138f580c82
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/damask/default.nix | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/applications/graphics/damask/default.nix

diff --git a/pkgs/applications/graphics/damask/default.nix b/pkgs/applications/graphics/damask/default.nix
new file mode 100644
index 000000000000..9336f7855db5
--- /dev/null
+++ b/pkgs/applications/graphics/damask/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, nix-update-script
+, blueprint-compiler
+, desktop-file-utils
+, gettext
+, gtk4
+, json-glib
+, libadwaita
+, libgee
+, libportal
+, libportal-gtk4
+, libsoup_3
+, meson
+, ninja
+, pkg-config
+, vala
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "damask";
+  version = "0.1.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "subpop";
+    repo = "damask";
+    rev = "v${version}";
+    sha256 = "sha256-CKt4CBwOjryXzvKdak/yWnT1OUZtDr8DugU6I1gXGzA";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gettext
+    gtk4
+    json-glib
+    libadwaita
+    libgee
+    libportal
+    libportal-gtk4
+    libsoup_3
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Automatically set wallpaper images from Internet sources";
+    homepage = "https://gitlab.gnome.org/subpop/damask";
+    maintainers = with maintainers; [ samdroid-apps ];
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+    mainProgram = "damask";
+  };
+}
