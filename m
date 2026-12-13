From: "Ellie Johnston" <jellie7118@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmic-ext-applet-now-playing: init at 0.2.1
Date: Sun, 13 Dec 2026 02:29:49 +0000
Message-ID: <601640.patch.baec66aa1048@nixpkgs.nixlore.dev>
In-Reply-To: <601640@nixpkgs.nixlore.dev>
References: <601640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601640/commits/baec66aa1048f563a9acf7504e4516d47dd2d3bf
X-GitHub-Login: EllieBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cosmic-ext-applet-now-playing/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
new file mode 100644
index 000000000000..47ba498933e2
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
@@ -0,0 +1,60 @@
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
+  buildInputs = [ dbus libxkbcommon wayland vulkan-loader ];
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
+  passthru.updateScript = nix-update-script {};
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
