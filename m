From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electronim: init at 0.0.102
Date: Fri, 22 Sep 2023 17:12:16 +0000
Message-ID: <256730.patch.959d86f16b73@nixpkgs.nixlore.dev>
In-Reply-To: <256730@nixpkgs.nixlore.dev>
References: <256730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256730/commits/959d86f16b73db4c1c8d445bd6c5882c6dceef9d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electronim/package.nix | 75 ++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/el/electronim/package.nix

diff --git a/pkgs/by-name/el/electronim/package.nix b/pkgs/by-name/el/electronim/package.nix
new file mode 100644
index 000000000000..d95dcded789d
--- /dev/null
+++ b/pkgs/by-name/el/electronim/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  moreutils,
+  makeWrapper,
+  electron,
+}:
+
+buildNpmPackage rec {
+  pname = "electronim";
+  version = "0.0.102";
+
+  src = fetchFromGitHub {
+    owner = "manusa";
+    repo = "electronim";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yx/5pdyy0JqtC2YPhgXstd+U+K7lwcX04Z+ZIs3lbLs=";
+  };
+
+  postPatch = ''
+    # move "electron" from "dependencies" to "devDependencies"
+    ${jq}/bin/jq ".devDependencies.electron = .dependencies.electron | del(.dependencies.electron)" package.json | ${moreutils}/bin/sponge package.json
+  '';
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  npmDepsHash = "sha256-cWlD0BuBEXIh33cbsVn0KBuzuDxMurxqj4wvGT8dtSE=";
+
+  buildPhase = ''
+    runHook preBuild
+
+    npm run prepack
+    npm exec electron-builder -- \
+        --dir \
+        -c.electronDist=${electron.dist} \
+        -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/electronim
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/electronim
+
+    makeWrapper ${electron}/bin/electron $out/bin/electronim \
+        --add-flags $out/share/electronim/resources/app.asar \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --inherit-argv0
+
+    install -Dm644 src/assets/icon_1024x1024.png $out/share/icons/hicolor/1024x1024/apps/electronim.png
+    install -Dm644 build-config/electronim.desktop $out/share/applications/electronim.desktop
+
+    substituteInPlace $out/share/applications/electronim.desktop \
+        --replace-fail '/opt/electronim/electronim' 'electronim' \
+        --replace-fail '/opt/electronim/assets/icon_1024x1024.png' 'electronim'
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/manusa/electronim/releases/tag/v${version}";
+    description = "Free/Libre Electron based multi instant messaging (IM) client";
+    homepage = "https://github.com/manusa/electronim";
+    license = lib.licenses.asl20;
+    mainProgram = "electronim";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = electron.meta.platforms;
+  };
+}
