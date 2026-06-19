From: "Benjamin" <benjily3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyroost: init at 0.17.0
Date: Fri, 19 Jun 2026 18:04:55 +0000
Message-ID: <533372.patch.d228b468ec2b@nixpkgs.nixlore.dev>
In-Reply-To: <533372@nixpkgs.nixlore.dev>
References: <533372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533372/commits/d228b468ec2ba3d9924da341088ff05b310a7b35
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-4-6, claude-opus-5-5)
---
 pkgs/by-name/ke/keyroost/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ke/keyroost/package.nix

diff --git a/pkgs/by-name/ke/keyroost/package.nix b/pkgs/by-name/ke/keyroost/package.nix
new file mode 100644
index 000000000000..a0cb8cd596f7
--- /dev/null
+++ b/pkgs/by-name/ke/keyroost/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  pkg-config,
+  pcsclite,
+  libxkbcommon,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  libGL,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "keyroost";
+  version = "0.17.0";
+
+  src = fetchFromGitHub {
+    owner = "framefilter";
+    repo = "keyroost";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M9pyk33ovB3+zURWjW+zec9PMBMy/jpN/VDXEU/LL24=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-Y0SnucXtfLPKTZ+z2EN8j9NQpQGeuY5h3AjaiiS185U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ pcsclite ];
+
+  # winit/glutin dlopen Wayland, X11, libxkbcommon, and OpenGL at runtime
+  postFixup = ''
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        wayland
+        libxkbcommon
+        libGL
+        libx11
+        libxcursor
+        libxi
+        libxrandr
+      ]
+    }" $out/bin/keyroost
+  '';
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/udev/rules.d udev/*
+    install -Dm444 -t $out/share/applications packaging/flatpak/io.github.framefilter.keyroost.desktop
+    install -Dm444 -t $out/share/metainfo packaging/flatpak/io.github.framefilter.keyroost.metainfo.xml
+    mkdir -p $out/share/icons
+    cp -r packaging/icons/hicolor $out/share/icons/
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/keyroostctl";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hardware security key management supporting FIDO2, OATH, OpenPGP, and PIV over PC/SC and USB HID";
+    homepage = "https://github.com/framefilter/keyroost";
+    changelog = "https://github.com/framefilter/keyroost/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ io12 ];
+    mainProgram = "keyroost";
+    platforms = lib.platforms.linux;
+  };
+})
