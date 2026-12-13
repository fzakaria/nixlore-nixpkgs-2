From: "Ellie Johnston" <jellie7118@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-ext-applet-now-playing: init at 0.2.1
Date: Sun, 13 Dec 2026 13:09:26 +0000
Message-ID: <601846.patch.35f6a06e93d4@nixpkgs.nixlore.dev>
In-Reply-To: <601846@nixpkgs.nixlore.dev>
References: <601846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601846/commits/35f6a06e93d4691e13cc92f6f281b4df369116b4
X-GitHub-Login: EllieBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cosmic-ext-applet-now-playing/package.nix | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
new file mode 100644
index 000000000000..5e10fc34084f
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch,
+  just,
+  libcosmicAppHook,
+  dbus,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-applet-now-playing";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "cosmic-ext-applet-now-playing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-itvWz4c4xLuGfZbIFEgmWpLoe/NVotVoxTjtWfnj5eQ=";
+  };
+
+  cargoHash = "sha256-4Kpkcvt+X1sUijPAhqNiqwpBucZgLG25ovw/X0TyVOc=";
+
+  nativeBuildInputs = [
+    just
+    libcosmicAppHook
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    dbus
+    libxkbcommon
+    wayland
+    vulkan-loader
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-applet-now-playing"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-now-playing/releases/tag/v0.2.1";
+    description = "A small COSMIC panel applet that shows what is currently playing via MPRIS.";
+    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-now-playing";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-applet-now-playing";
+    maintainers = with lib.maintainers; [ EllieBytes ];
+    platforms = lib.platforms.linux;
+  };
+})
