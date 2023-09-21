From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] share-preview: init at 0.3.0
Date: Thu, 21 Sep 2023 07:55:42 +0000
Message-ID: <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
In-Reply-To: <256453@nixpkgs.nixlore.dev>
References: <256453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256453/commits/c165a1094bfbfba530f2041383388d8ad5f6868f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/share-preview/package.nix | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sh/share-preview/package.nix

diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
new file mode 100644
index 000000000000..9f7290bb7b26
--- /dev/null
+++ b/pkgs/by-name/sh/share-preview/package.nix
@@ -0,0 +1,70 @@
+{ fetchFromGitHub
+, rustPlatform
+, pkg-config
+, lib
+, openssl
+, glib
+, graphene
+, pango
+, gdk-pixbuf
+, gtk4
+, libadwaita
+, meson
+, desktop-file-utils
+, ninja
+, wrapGAppsHook
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "share-preview";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rafaelmardojai";
+    repo = "share-preview";
+    rev = "refs/tags/${version}";
+    hash = "sha256-CsnWQxE2r+uWwuEzHpY/lpWS5i8OXvhRKvy2HzqnQ5U=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    meson builddir --prefix=$out
+    meson builddir --reconfigure
+    cd builddir
+
+    runHook postBuild
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    glib
+    gtk4
+    desktop-file-utils
+    ninja
+  ];
+  buildInputs = [
+    openssl
+    glib
+    graphene
+    pango
+    gdk-pixbuf
+    gtk4
+    libadwaita
+    wrapGAppsHook
+  ];
+
+  cargoHash = "sha256-H0IDKf5dz+zPnh/zHYP7kCYWHLeP33zHip6K+KCq4is=";
+
+  meta = with lib; {
+    description = "Test social media cards locally";
+    longDescription = ''
+      Preview and debug websites metadata tags for social media share
+    '';
+    homepage = "https://github.com/rafaelmardojai/share-preview";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ gaykitty ];
+    platforms = platforms.all;
+  };
+}
