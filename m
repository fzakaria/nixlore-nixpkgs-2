From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sticky: init at 0.1.1
Date: Sat, 04 Mar 2023 13:03:03 +0000
Message-ID: <219492.patch.6bcec5f2f0d5@nixpkgs.nixlore.dev>
In-Reply-To: <219492@nixpkgs.nixlore.dev>
References: <219492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219492/commits/6bcec5f2f0d54cc43e4b80d28f995e8aa907a338
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/sticky-vixalien/default.nix          | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/applications/misc/sticky-vixalien/default.nix

diff --git a/pkgs/applications/misc/sticky-vixalien/default.nix b/pkgs/applications/misc/sticky-vixalien/default.nix
new file mode 100644
index 000000000000..410c377f9c89
--- /dev/null
+++ b/pkgs/applications/misc/sticky-vixalien/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchYarnDeps
+, writeText
+, appstream-glib
+, desktop-file-utils
+, fixup_yarn_lock
+, gjs
+, glib
+, gtk4
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
+, yarn
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sticky";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "vixalien";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-qyCXlU6aKjBr8tTo/es1WqVaz/B5O/O4clsmuHznJss=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    fixup_yarn_lock
+    gjs
+    glib
+    gtk4
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    yarn
+  ];
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-HQC13KiLTP0akkH9hHyV/ephSwzPmnys1AavSNZ+8Oo=";
+  };
+
+  yarnrc = writeText ".yarnrc" "yarn-offline-mirror \"${offlineCache}\"";
+
+  mesonFlags = [ "-Dyarnrc=${yarnrc}" ];
+
+  preBuild = ''
+    # meson's setup hook cd into build
+    fixup_yarn_lock ../yarn.lock
+  '';
+
+  postFixup = ''
+    # gjs uses the invocation name to add gresource files
+    # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
+    # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
+    # To work around this, we manually set the the name as done in foliate
+    # - https://github.com/NixOS/nixpkgs/blob/3bacde6273b09a21a8ccfba15586fb165078fb62/pkgs/applications/office/foliate/default.nix#L23
+    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.vixalien.sticky';" $out/bin/.com.vixalien.sticky-wrapped
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/vixalien/sticky";
+    description = "A simple sticky notes app";
+    maintainers = with maintainers; [ linsui ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8086a44fe793..488f0228e448 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38336,6 +38336,8 @@ with pkgs;
 
   sticky = callPackage ../applications/misc/sticky { };
 
+  sticky-vixalien = callPackage ../applications/misc/sticky-vixalien { };
+
   stork = darwin.apple_sdk_11_0.callPackage ../applications/misc/stork {
     inherit (darwin.apple_sdk_11_0.frameworks) Security;
   };
