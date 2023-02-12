From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] headless-shell: init at chromium stable
Date: Sun, 12 Feb 2023 23:38:58 +0000
Message-ID: <216085.patch.c7eef4c85a47@nixpkgs.nixlore.dev>
In-Reply-To: <216085@nixpkgs.nixlore.dev>
References: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085/commits/c7eef4c85a47ec66d4e89ba8cc2ba7f3300a0294
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   |   6 +
 .../networking/browsers/chromium/default.nix  |   2 +
 .../browsers/chromium/headless-shell.nix      | 132 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 142 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/chromium/headless-shell.nix

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 0ba017a725f2..d182774bc055 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -93,6 +93,7 @@
   libpulseaudio ? null,
   ungoogled ? false,
   ungoogled-chromium,
+  useSystemLibffi ? true,
   # Optional dependencies:
   libgcrypt ? null, # cupsSupport
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -720,9 +721,14 @@ let
         chrome_pgo_phase = 0;
         clang_base_path = "${llvmCcAndBintools}";
         use_qt = false;
+      }
+      // lib.optionalAttrs useSystemLibffi {
+
         # To fix the build as we don't provide libffi_pic.a
         # (ld.lld: error: unable to find library -l:libffi_pic.a):
         use_system_libffi = true;
+      }
+      // {
         # Use nixpkgs Rust compiler instead of the one shipped by Chromium.
         rust_sysroot_absolute = "${buildPackages.rustc}";
         rust_bindgen_root = "${buildPackages.rust-bindgen}";
diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 24a55e28c316..215690bf8b78 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -33,6 +33,7 @@
   ungoogled ? false, # Whether to build chromium or ungoogled-chromium
   cupsSupport ? true,
   pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  useSystemLibffi ? true,
   commandLineArgs ? "",
   pkgsBuildBuild,
   pkgs,
@@ -76,6 +77,7 @@ let
         cupsSupport
         pulseSupport
         ungoogled
+        useSystemLibffi
         ;
       gnChromium = buildPackages.gn.overrideAttrs (
         oldAttrs:
diff --git a/pkgs/applications/networking/browsers/chromium/headless-shell.nix b/pkgs/applications/networking/browsers/chromium/headless-shell.nix
new file mode 100644
index 000000000000..f5b86a49006d
--- /dev/null
+++ b/pkgs/applications/networking/browsers/chromium/headless-shell.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  callPackage,
+  fontconfig,
+  makeWrapper,
+}:
+
+let
+  mkChromiumDerivation =
+    (callPackage ./. {
+      ungoogled = false;
+      enableWideVine = false;
+      pulseSupport = false;
+      cupsSupport = false;
+      proprietaryCodecs = false;
+      useSystemLibffi = false;
+    }).passthru.mkDerivation;
+
+in
+
+mkChromiumDerivation (base: rec {
+  name = "headless_shell";
+  packageName = "chromium-headless-shell";
+  buildTargets = [
+    "chrome_sandbox"
+    "headless_shell"
+  ];
+
+  outputs = [ "out" ];
+
+  nativeBuildInputs = [ makeWrapper ] ++ base.nativeBuildInputs;
+
+  gnFlags = {
+    ### Copy the contents of build/args/headless.gn, as docker-headless-shell does ###
+    ### Doesn't seem possible to just emit an import for that file ###
+    use_ozone = true;
+    ozone_auto_platforms = false;
+    ozone_platform = "headless";
+    ozone_platform_headless = true;
+    angle_enable_vulkan = true;
+    angle_enable_swiftshader = true;
+
+    # Embed resource.pak into binary to simplify deployment.
+    headless_use_embedded_resources = true;
+    headless_enable_commands = false;
+
+    # Don't use Prefs component, disabling access to Local State prefs.
+    headless_use_prefs = false;
+
+    # Don't use Policy component, disabling all policies.
+    headless_use_policy = false;
+
+    # Remove a dependency on a system fontconfig library.
+    use_bundled_fontconfig = true;
+
+    # In order to simplify deployment we build ICU data file
+    # into binary.
+    icu_use_data_file = false;
+
+    # Use embedded data instead external files for headless in order
+    # to simplify deployment.
+    v8_use_external_startup_data = false;
+
+    enable_nacl = false;
+    enable_print_preview = false;
+    enable_remoting = false;
+    use_alsa = false;
+    use_bluez = false;
+    use_cups = false;
+    use_dbus = false;
+    use_gio = false;
+    use_kerberos = false;
+    use_libpci = false;
+    use_pulseaudio = false;
+    use_udev = false;
+    rtc_use_pipewire = false;
+    v8_enable_lazy_source_positions = false;
+    use_glib = false;
+    use_gtk = false;
+    use_pangocairo = false;
+
+    # Extra stuff inspired by docker-headless-shell
+    is_debug = false;
+    symbol_level = 0;
+    blink_symbol_level = 0;
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cd "$buildPath"
+
+    cp -a ./{headless_shell,chrome_sandbox} $out/bin
+    cp -a *.so $out/bin
+
+    rm $out/bin/libEGL.so
+    rm $out/bin/libGLESv2.so
+
+    cd $out/bin
+    mv chrome_sandbox chrome-sandbox
+    mv headless_shell headless-shell
+
+    wrapProgram $out/bin/headless-shell \
+      --set CHROME_DEVEL_SANDBOX $out/bin/chrome-sandbox \
+      --set FONTCONFIG_PATH "${fontconfig.out}/etc/fonts/"
+
+    chmod -x *.so
+  '';
+
+  dontFixup = true;
+  postFixup = null;
+
+  sandboxExecutableName = "chrome-sandbox";
+
+  passthru = { inherit sandboxExecutableName; };
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = with lib; {
+    description = "An open source web browser from Google";
+    longDescription = ''
+      Chromium is an open source web browser from Google that aims to build a
+      safer, faster, and more stable way for all Internet users to experience
+      the web. It has a minimalist user interface and provides the vast majority
+      of source code for Google Chrome (which has some additional features).
+    '';
+    homepage = "https://www.chromium.org/";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    mainProgram = "chromium";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9be6f95eae2..70cec559cc9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13081,6 +13081,8 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or {});
 
+  chromiumHeadlessShell = callPackage ../applications/networking/browsers/chromium/headless-shell.nix {};
+
   chuck = callPackage ../applications/audio/chuck {
     inherit (darwin) DarwinTools;
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon CoreAudio CoreMIDI CoreServices Kernel MultitouchSupport;
