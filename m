From: "temidaradev" <temidaradev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kopuz: 0.14.0 -> 1.2.1
Date: Thu, 19 Nov 2026 14:05:18 +0000
Message-ID: <590474.patch.7c231164204d@nixpkgs.nixlore.dev>
In-Reply-To: <590474@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474/commits/7c231164204da6aec48f335b31d35b4ffaae7b07
X-GitHub-Login: temidaradev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md |   2 +
 pkgs/by-name/ko/kopuz/kopuzd.nix     | 104 +++++++++++++++
 pkgs/by-name/ko/kopuz/package.nix    | 185 ++++++++-------------------
 pkgs/by-name/ko/kopuz/plugins.nix    |  41 ++++++
 4 files changed, 199 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/ko/kopuz/kopuzd.nix
 create mode 100644 pkgs/by-name/ko/kopuz/plugins.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 7e52b8e94f50..d6e2f413488b 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,8 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- `kopuz` 1.0 switches from the Dioxus desktop app to the GPUI app on Linux. The Nixpkgs package is now Linux-only. The release removes Last.fm integration and changes the license to EUPL-1.2. See the [Kopuz 1.0 release notes](https://github.com/Kopuz-org/kopuz/releases/tag/v1.0.0).
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/ko/kopuz/kopuzd.nix b/pkgs/by-name/ko/kopuz/kopuzd.nix
new file mode 100644
index 000000000000..e1228b379405
--- /dev/null
+++ b/pkgs/by-name/ko/kopuz/kopuzd.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchurl,
+  callPackage,
+  kopuz,
+  pkg-config,
+  cmake,
+  git,
+  makeWrapper,
+  aws-lc,
+  openssl,
+  cacert,
+  alsa-lib,
+  libopus,
+  sqlite,
+  ffmpeg,
+  libcdio,
+  libcdio-paranoia,
+}:
+
+let
+  rustyV8Version = "130.0.7";
+  rustyV8Target = stdenv.hostPlatform.rust.rustcTarget;
+  rustyV8Hashes = {
+    "aarch64-unknown-linux-gnu" = "sha256-vu/ns1q+53FZ98tVCWZmsHYwwRBH1fOnTdBlhjcpkVo=";
+    "x86_64-unknown-linux-gnu" = "sha256-pkdsuU6bAkcIHEZUJOt5PXdzK424CEgTLXjLtQ80t10=";
+  };
+  librustyV8 = fetchurl {
+    url = "https://github.com/denoland/rusty_v8/releases/download/v${rustyV8Version}/librusty_v8_release_${rustyV8Target}.a.gz";
+    hash = rustyV8Hashes.${rustyV8Target};
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kopuzd";
+  inherit (kopuz) version src;
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-mxkxMfpZCMpCSDcAdqgG4ow+psBQhsRaGwAzW/gFWzw=";
+
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/*/sqlx-sqlite-*/src/connection/establish.rs \
+      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    git
+    makeWrapper
+  ];
+
+  buildInputs = [
+    aws-lc
+    openssl
+    alsa-lib
+    libopus
+    sqlite
+  ];
+
+  env = {
+    RUSTY_V8_ARCHIVE = librustyV8;
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+    KOPUZ_PLUGIN_WASM_DIR = finalAttrs.passthru.plugins;
+  };
+
+  cargoBuildFlags = [
+    "-p"
+    "kopuz-kopuzd"
+    "-p"
+    "kopuz-ctl"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  postInstall = ''
+    install -Dm644 packaging/systemd/kopuzd.service $out/share/systemd/user/kopuzd.service
+    substituteInPlace $out/share/systemd/user/kopuzd.service \
+      --replace-fail "ExecStart=kopuzd" "ExecStart=$out/bin/kopuzd"
+
+    wrapProgram $out/bin/kopuzd \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libcdio
+          libcdio-paranoia
+        ]
+      }
+  '';
+
+  passthru.plugins = callPackage ./plugins.nix { kopuzd = finalAttrs.finalPackage; };
+
+  meta = {
+    inherit (kopuz.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+    description = "Music daemon and command-line client for Kopuz";
+    mainProgram = "kopuzd";
+  };
+})
diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index fc2eafb665f2..26d5988204b5 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -1,176 +1,95 @@
 {
   lib,
-  stdenv,
   rustPlatform,
-  pkg-config,
-  aws-lc,
-  cmake,
-  git,
-  openssl,
-  cacert,
-  tailwindcss_4,
-  dioxus-cli,
-  yt-dlp,
   fetchFromGitHub,
-  fetchurl,
-  libopus,
-  sqlite,
-  # Linux only
-  wrapGAppsHook3,
-  webkitgtk_4_1,
-  gtk3,
-  libsoup_3,
-  glib-networking,
-  alsa-lib,
-  xdotool,
+  callPackage,
+  pkg-config,
+  makeWrapper,
+  rust-jemalloc-sys,
   wayland,
-  dbus,
-  libayatana-appindicator,
+  vulkan-loader,
+  libxcb,
+  libxkbcommon,
+  libx11,
+  fontconfig,
+  freetype,
 }:
 
 let
-  rustyV8Version = "130.0.7";
-  rustyV8Target = stdenv.hostPlatform.rust.rustcTarget;
-  rustyV8Hashes = {
-    "aarch64-apple-darwin" = "sha256-9tvQD08OdW6GoNnx/3vgS27D9Aj9YdQdNJ9SgNvwAOo=";
-    "aarch64-unknown-linux-gnu" = "sha256-vu/ns1q+53FZ98tVCWZmsHYwwRBH1fOnTdBlhjcpkVo=";
-    "x86_64-unknown-linux-gnu" = "sha256-pkdsuU6bAkcIHEZUJOt5PXdzK424CEgTLXjLtQ80t10=";
-  };
-  librustyV8 = fetchurl {
-    url = "https://github.com/denoland/rusty_v8/releases/download/v${rustyV8Version}/librusty_v8_release_${rustyV8Target}.a.gz";
-    hash =
-      rustyV8Hashes.${rustyV8Target}
-        or (throw "no prebuilt librusty_v8 hash for target ${rustyV8Target}");
-  };
+  gpuiLibs = [
+    wayland
+    vulkan-loader
+    libxcb
+    libxkbcommon
+    libx11
+    fontconfig
+    freetype
+  ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "kopuz";
-  version = "0.14.0";
+  version = "1.2.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kopuz-org";
     repo = "kopuz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqfI4v3J6GAMTQaB+UhnLlwpfBKFJq2JUl7fZMt1yxE=";
+    hash = "sha256-VmswLBHBJTw5jcr5i8nPume+AzConPli1L+Lzpks8Iw=";
   };
 
-  cargoHash = "sha256-lu1PaWf02D0dK+IV+fIzIKNr8ORfkSHFnRhnPdXaueI=";
+  cargoRoot = "apps/kopuz";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-bTwtWgvBSHTYTVv3Nb9N0eVVcKZefFjhk9u06lWf5MM=";
 
-  # sqlx < 0.8.4 opens "sqlite::memory:" without SQLITE_OPEN_URI, so with the
-  # system SQLite every pooled connection gets its own empty database.
-  # https://github.com/launchbadge/sqlx/pull/3289
   postPatch = ''
-    substituteInPlace $cargoDepsCopy/*/sqlx-sqlite-*/src/connection/establish.rs \
-      --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+    bash scripts/pin-frontend.sh --no-lock apps/kopuz ${finalAttrs.version}
   '';
 
-  env = {
-    RUSTY_V8_ARCHIVE = librustyV8;
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
-
   nativeBuildInputs = [
     pkg-config
-    cmake
-    tailwindcss_4
-    dioxus-cli
-    git
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    aws-lc
-    libopus
-    sqlite
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    webkitgtk_4_1
-    gtk3
-    libsoup_3
-    glib-networking
-    alsa-lib
-    openssl
-    xdotool
-    wayland
-    dbus
-    libayatana-appindicator
+    makeWrapper
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    tailwindcss -i tailwind.css -o crates/kopuz/assets/tailwind.css --minify
-
-    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-            mkdir -p "$TMPDIR/fake-bin"
-            cat > "$TMPDIR/fake-bin/codesign" << 'CODESIGN_EOF'
-      #!/bin/sh
-      exec true
-      CODESIGN_EOF
-            chmod +x "$TMPDIR/fake-bin/codesign"
-            export PATH="$TMPDIR/fake-bin:$PATH"
-    ''}
-
-    dx build --release --platform desktop -p kopuz --offline --frozen
-
-    runHook postBuild
-  '';
+  buildInputs = [ rust-jemalloc-sys ] ++ gpuiLibs;
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-
-    ${
-      if stdenv.hostPlatform.isLinux then
-        ''
-          cp -r target/dx/kopuz/release/linux/app/* $out/bin/
-
-          install -Dm644 data/com.temidaradev.kopuz.desktop \
-            $out/share/applications/com.temidaradev.kopuz.desktop
-          substituteInPlace $out/share/applications/com.temidaradev.kopuz.desktop \
-            --replace-fail "Exec=kopuz" "Exec=$out/bin/kopuz"
+  cargoBuildFlags = [
+    "-p"
+    "kopuz"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
-          install -Dm644 data/com.temidaradev.kopuz.metainfo.xml \
-            $out/share/metainfo/com.temidaradev.kopuz.metainfo.xml
+  postInstall = ''
+    ln -s ${finalAttrs.passthru.kopuzd}/bin/{kopuzd,kopuzctl} $out/bin/
+    mkdir -p $out/share
+    ln -s ${finalAttrs.passthru.kopuzd}/share/systemd $out/share/systemd
 
-          install -Dm644 crates/kopuz/assets/logo.png \
-            $out/share/icons/hicolor/256x256/apps/com.temidaradev.kopuz.png
-        ''
-      else
-        ''
-          # Dioxus outputs the bundle at macos/Kopuz.app (capitalised, no app/ subdir)
-          cp -r target/dx/kopuz/release/macos/Kopuz.app $out/bin/kopuz.app
-          # Symlink whatever binary dioxus placed in MacOS/ (name may differ in case)
-          macBin=$(find $out/bin/kopuz.app/Contents/MacOS -maxdepth 1 -type f | head -1)
-          ln -s "$macBin" $out/bin/kopuz
-        ''
-    }
+    install -Dm644 data/moe.kopuz.kopuz.desktop $out/share/applications/moe.kopuz.kopuz.desktop
+    substituteInPlace $out/share/applications/moe.kopuz.kopuz.desktop \
+      --replace-fail "Exec=kopuz" "Exec=$out/bin/kopuz"
+    install -Dm644 data/moe.kopuz.kopuz.metainfo.xml $out/share/metainfo/moe.kopuz.kopuz.metainfo.xml
+    install -Dm644 apps/kopuz/assets/logo.svg \
+      $out/share/icons/hicolor/scalable/apps/moe.kopuz.kopuz.svg
 
-    runHook postInstall
+    wrapProgram $out/bin/kopuz --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath gpuiLibs}
   '';
 
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    gappsWrapperArgs+=(
-      --chdir $out/bin
-      --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
-    )
-  '';
+  passthru.kopuzd = callPackage ./kopuzd.nix { kopuz = finalAttrs.finalPackage; };
 
   meta = {
     description = "Fast, modern music player with Jellyfin and local library support";
     homepage = "https://github.com/Kopuz-org/kopuz";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/Kopuz-org/kopuz/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [
       temidaradev
       NotAShelf
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "kopuz";
   };
 })
diff --git a/pkgs/by-name/ko/kopuz/plugins.nix b/pkgs/by-name/ko/kopuz/plugins.nix
new file mode 100644
index 000000000000..2a4743aa44b1
--- /dev/null
+++ b/pkgs/by-name/ko/kopuz/plugins.nix
@@ -0,0 +1,41 @@
+{
+  pkgsCross,
+  lld,
+  wasm-component-ld,
+  kopuzd,
+}:
+
+pkgsCross.wasm32-wasip1.rustPlatform.buildRustPackage {
+  pname = "kopuz-plugins";
+  inherit (kopuzd) version src cargoDeps;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    lld
+    wasm-component-ld
+  ];
+
+  env.RUSTFLAGS = "-C linker=wasm-component-ld";
+
+  buildType = "plugin";
+  cargoBuildFlags = [
+    "-p"
+    "kopuz-plugin-clippsly"
+    "-p"
+    "kopuz-plugin-soundcloud"
+  ];
+
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t "$out" target/wasm32-wasip1/plugin/*.wasm
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (kopuzd.meta) homepage license maintainers;
+    description = "Official source plugins embedded in kopuz";
+  };
+}
