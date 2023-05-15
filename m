From: "NotAShelf" <itsashelf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sfwbar: init at `v1.0_beta11`
Date: Mon, 15 May 2023 13:15:44 +0000
Message-ID: <232043.patch.c972761e4dd7@nixpkgs.nixlore.dev>
In-Reply-To: <232043@nixpkgs.nixlore.dev>
References: <232043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232043/commits/c972761e4dd7b1e3d640a91935a5974a418f7940
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sfwbar/default.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/applications/misc/sfwbar/default.nix

diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
new file mode 100644
index 000000000000..d08d8fdf48d9
--- /dev/null
+++ b/pkgs/applications/misc/sfwbar/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gtk3,
+  meson,
+  ninja,
+  json_c,
+  pkg-config,
+  gtk-layer-shell,
+  libpulseaudio,
+  libmpdclient,
+  libxkbcommon,
+}:
+stdenv.mkDerivation rec {
+  pname = "sfwbar";
+  version = "v1.0_beta11";
+
+  src = fetchFromGitHub {
+    owner = "LBCrion";
+    repo = pname;
+    rev = version;
+    sha256 = "PmpiO5gvurpaFpoq8bQdZ53FYSVDnyjN8MxDpelMnAU=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+    meson
+    ninja
+    pkg-config
+    json_c
+    gtk-layer-shell
+    libpulseaudio
+    libmpdclient
+    libxkbcommon
+  ];
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "A flexible taskbar application for wayland compositors, designed with a stacking layout in mind";
+    platforms = ["x86_64-linux"];
+    maintainers = with maintainers; [NotAShelf];
+    license = licenses.gpl3;
+  };
+}
