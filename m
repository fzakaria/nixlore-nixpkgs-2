From: "Ellie Johnston" <jellie7118@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! cosmic-ext-applet-now-playing: init at 0.2.1
Date: Sun, 13 Dec 2026 02:44:58 +0000
Message-ID: <601644.patch.5bf08ba1c27f@nixpkgs.nixlore.dev>
In-Reply-To: <601644@nixpkgs.nixlore.dev>
References: <601644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601644/commits/5bf08ba1c27ffbcbb7456d30403a15bbc7589acf
X-GitHub-Login: EllieBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-applet-now-playing/package.nix      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
index 47ba498933e2..5e10fc34084f 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-now-playing/package.nix
@@ -32,7 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ dbus libxkbcommon wayland vulkan-loader ];
+  buildInputs = [
+    dbus
+    libxkbcommon
+    wayland
+    vulkan-loader
+  ];
 
   dontUseJustBuild = true;
   dontUseJustCheck = true;
@@ -46,7 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-ext-applet-now-playing"
   ];
 
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
 
   meta = {
     changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-now-playing/releases/tag/v0.2.1";
