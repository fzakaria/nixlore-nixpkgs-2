From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rill: init at 0.8.0
Date: Sun, 18 Oct 2026 15:29:44 +0000
Message-ID: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
In-Reply-To: <575637@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637/commits/45cc28010610301145e150181e9b2716e3621f9d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018152944.uDzZt7exZNu2Ik-eMn1WZHIpCkbbXihSXYToBbMPGgg@z>

Co-authored-by: Yiyu Zhou <yiyu@yiyuzhou.io>
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/ri/rill/package.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ri/rill/package.nix

diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
new file mode 100644
index 000000000000..2be8a505afeb
--- /dev/null
+++ b/pkgs/by-name/ri/rill/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+
+  # nativeBuildInputs
+  pkg-config,
+  zig_0_17,
+
+  # buildInputs
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+
+  # passthru
+  nix-update-script,
+}:
+let
+  zig = zig_0_17;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rill";
+  version = "0.8.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "lzj15";
+    repo = "rill";
+    tag = finalAttrs.version;
+    hash = "sha256-p6NFkIHhgPcPl69hLNcT+VrwL38Rflf7itc76eWnr1E=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-+FqBKmzOEqhPEykvMhNsuyKTKWc5/x19anbk5LNxokM=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    zig
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+    wayland-protocols
+    wayland-scanner
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalist scrolling window manager for river";
+    homepage = "https://codeberg.org/lzj15/rill";
+    changelog = "https://codeberg.org/lzj15/rill/src/branch/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      evanwporter
+      yiyu
+    ];
+    inherit (wayland.meta) platforms;
+    mainProgram = "rill";
+  };
+})
