From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fmodstudio: init at 2.03.16
Date: Wed, 18 Feb 2026 17:48:27 +0000
Message-ID: <491823.patch.ecece29dd971@nixpkgs.nixlore.dev>
In-Reply-To: <491823@nixpkgs.nixlore.dev>
References: <491823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491823/commits/ecece29dd9710bdf8c9155ffaff1806cf6fd17b2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmodstudio/package.nix | 109 +++++++++++++++++++++++++
 pkgs/by-name/fm/fmodstudio/update.nu   |  99 ++++++++++++++++++++++
 2 files changed, 208 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmodstudio/package.nix
 create mode 100755 pkgs/by-name/fm/fmodstudio/update.nu

diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
new file mode 100644
index 000000000000..9c46a03a4180
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  dpkg,
+  qt6,
+  wrapGAppsHook3,
+  requireFile,
+  runCommand,
+  icu56,
+  libopus,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fmodstudio";
+  version = "2.03.16";
+
+  src = requireFile {
+    url = "https://www.fmod.com/download#fmodstudio";
+    name = "fmodstudio${lib.replaceString "." "" finalAttrs.version}linux64-installer.deb";
+    hash = "sha256-ZOowNGS9Tp+Zr/alj3Gvu2TmqATSgyC7YkGXGzUFhiM=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3 # GSettings schemas for GTK file dialogs (Qt's GTK theme)
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebengine
+    (lib.getLib stdenv.cc.cc)
+    icu56
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    for exe in fmodstudio fmodstudiocl; do
+      install -Dm755 opt/fmodstudio/$exe $out/share/fmodstudio/$exe
+      ln -s $out/share/fmodstudio/$exe $out/bin/$exe
+    done
+
+    install -Dm755 -t $out/lib opt/fmodstudio/lib/{libstudio.so,libfsbvorbis.so}
+
+    cp -r -t $out/share/fmodstudio opt/fmodstudio/{Plugins,Scripts,documentation,examples,extras}
+
+    cp -r -t $out/share usr/share/*
+    substituteInPlace $out/share/applications/fmodstudio.desktop \
+      --replace-fail /opt/fmodstudio/ $out/bin/
+
+    runHook postInstall
+  '';
+
+  # libstudio.so dlopen()s its bank encoders by bare name.
+  appendRunpaths = [
+    "${placeholder "out"}/lib" # libfsbvorbis.so
+    (lib.makeLibraryPath [ libopus ]) # libopus.so
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru = {
+    # A fresh project has no encoding cache, so the build logs a harmless
+    # "FSBank error (7)" for every cache lookup in .cache/fsbcache.
+    tests.build-example-banks =
+      runCommand "fmodstudio-build-example-banks"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          export HOME=$(mktemp -d) QT_QPA_PLATFORM=minimal
+          fmodstudiocl -unpack examples ${finalAttrs.finalPackage}/share/fmodstudio/examples/Examples.fspackage
+          fmodstudiocl -build -ignore-warnings examples/Examples/Examples.fspro
+
+          # Switch the encoding format from Vorbis (3) to Opus (5).
+          substituteInPlace examples/Examples/Metadata/EncodingSetting/*.xml \
+            --replace-fail '<value>3</value>' '<value>5</value>'
+          fmodstudiocl -build -ignore-warnings examples/Examples/Examples.fspro
+
+          touch $out
+        '';
+
+    # nixpkgs-update: no auto update
+    updateScript = ./update.nu;
+  };
+
+  meta = {
+    description = "Desktop application for creation of adaptive audio";
+    homepage = "https://www.fmod.com/studio";
+    changelog = "https://www.fmod.com/docs/${lib.versions.majorMinor finalAttrs.version}/studio/welcome-to-fmod-studio-revision-history.html";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    hydraPlatforms = [ ]; # requireFile used as src
+    mainProgram = "fmodstudio";
+    maintainers = with lib.maintainers; [ ilkecan ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/fm/fmodstudio/update.nu b/pkgs/by-name/fm/fmodstudio/update.nu
new file mode 100755
index 000000000000..dfb0ac47b141
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/update.nu
@@ -0,0 +1,99 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p nushell
+
+# Skip releases labelled "Early Access" on https://www.fmod.com/download.
+const early_access_versions = ["2.04.01"]
+
+def parse-version []: string -> record<major: int, minor: int, patch: int> {
+  split row "." | into int | {major: $in.0, minor: $in.1, patch: $in.2}
+}
+
+def is-newer [version: string, than: string]: nothing -> bool {
+  $version != $than and ([$than $version] | latest) == $version
+}
+
+def latest []: list<string> -> oneof<string, nothing> {
+  sort-by {|version| $version | parse-version | values } | last
+}
+
+def major-minor [major: int, minor: int]: nothing -> string {
+  $"($major).($minor | fill --alignment right --character '0' --width 2)"
+}
+
+def latest-release [major_minor: string, --optional]: nothing -> oneof<string, nothing> {
+  # www.fmod.com renders its docs with JavaScript. This host serves them as
+  # static HTML.
+  let url = $"https://d1s9dnlmdewoh1.cloudfront.net/($major_minor)/studio/welcome-to-fmod-studio-revision-history.html"
+  let response = http get --full --allow-errors $url
+  if $optional and $response.status == 404 {
+    return null
+  }
+  if $response.status != 200 {
+    error make { msg: $"GET ($url) returned ($response.status)" }
+  }
+  $response.body
+    | parse --regex '(?<version>\d+\.\d+\.\d+) - Studio Tool'
+    | get version
+    | latest
+}
+
+def eval-attr [attr: string, path: string]: nothing -> string {
+  ^nix eval --raw --file . $"($attr).($path)"
+}
+
+def ensure-early-access-versions-pruned [old_version: string]: nothing -> nothing {
+  let stale = $early_access_versions | where not (is-newer $it $old_version)
+  if ($stale | is-not-empty) {
+    print --stderr $"Remove ($stale | str join ', ') from `early_access_versions` in update.nu. Only versions newer than ($old_version) belong there."
+    exit 1
+  }
+}
+
+def latest-version [version: string]: nothing -> string {
+  let parts = $version | parse-version
+  [
+    (latest-release (major-minor $parts.major $parts.minor))
+    (latest-release --optional (major-minor $parts.major ($parts.minor + 1)))
+    (latest-release --optional (major-minor ($parts.major + 1) 0))
+  ]
+    | compact
+    | where $it not-in $early_access_versions
+    | latest
+}
+
+# update-source-version rejects requireFile sources with an SRI hash, because
+# their `outputHashAlgo` is empty.
+# TODO: switch to update-source-version once
+# https://github.com/NixOS/nixpkgs/pull/600808 is merged.
+def bump-version-with-fake-hash [attr: string, old_version: string, new_version: string]: nothing -> nothing {
+  let old_hash = eval-attr $attr src.outputHash
+  let file = eval-attr $attr meta.position | str replace --regex ':\d+$' ''
+  open --raw $file
+    | str replace $'version = "($old_version)";' $'version = "($new_version)";'
+    | str replace $'"($old_hash)"' 'lib.fakeHash'
+    | save --force $file
+}
+
+def main [] {
+  let attr = $env.UPDATE_NIX_ATTR_PATH
+  let old_version = $env.UPDATE_NIX_OLD_VERSION
+
+  ensure-early-access-versions-pruned $old_version
+
+  let new_version = latest-version $old_version
+
+  if not (is-newer $new_version $old_version) {
+    return
+  }
+
+  bump-version-with-fake-hash $attr $old_version $new_version
+
+  let deb = eval-attr $attr src.name
+  print --stderr $"Updated ($attr) to ($new_version) with `lib.fakeHash` as its hash.
+Download ($deb) from https://www.fmod.com/download and run:
+  nix store add --mode flat ($deb)
+  nix hash file ($deb)
+Then replace `lib.fakeHash` with the printed hash.
+If the download page labels ($new_version) as Early Access, revert the changes to package.nix instead. Then add ($new_version) to `early_access_versions` in update.nu and run the update again."
+  exit 1
+}
