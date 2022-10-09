From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja-desktop: init at 0.24.6
Date: Sun, 09 Oct 2022 13:24:45 +0000
Message-ID: <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231/commits/e52cc49453a4c667caef62a816f70a1bd7d47b91
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 123 ++++++++++++++++++++
 pkgs/by-name/vi/vikunja/package.nix         |   5 +-
 2 files changed, 127 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/vi/vikunja-desktop/package.nix

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
new file mode 100644
index 000000000000..0e478625d529
--- /dev/null
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  makeDesktopItem,
+  pnpm,
+  pnpmConfigHook,
+  nodejs,
+  electron,
+  unstableGitUpdater,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  vikunja,
+}:
+
+let
+  executableName = "vikunja-desktop";
+  version = "0.24.6";
+  src = fetchFromGitHub {
+    owner = "go-vikunja";
+    repo = "vikunja";
+    rev = "v${version}";
+    hash = "sha256-yUUZ6gPI2Bte36HzfUE6z8B/I1NlwWDSJA2pwkuzd34=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  name = "vikunja-desktop-${version}";
+  pname = finalAttrs.name;
+  inherit version src;
+
+  sourceRoot = "${finalAttrs.src.name}/desktop";
+  pnpmInstallFlags = [ "--shamefully-hoist" ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      pnpmInstallFlags
+      ;
+    fetcherVersion = 1;
+    hash = "sha256-orFwjmS1KF82JiQa+BE92YOtKsnYiKVzLXrpjtbe1z8=";
+  };
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+    vikunja.passthru.frontend
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    sed -i "s/\$${version}/${version}/g" package.json
+    sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
+    ln -s '${vikunja.passthru.frontend}' frontend
+    pnpm run pack -c.electronDist="${electron.dist}" -c.electronVersion="${electron.version}"
+
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/lib/vikunja-desktop"
+    cp -r ./dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/vikunja-desktop"
+    cp -r ./node_modules "$out/share/lib/vikunja-desktop/resources"
+
+    install -Dm644 "build/icon.png" "$out/share/icons/hicolor/256x256/apps/vikunja-desktop.png"
+
+    # use makeShellWrapper (instead of the makeBinaryWrapper provided by wrapGAppsHook3) for proper shell variable expansion
+    # see https://github.com/NixOS/nixpkgs/issues/172583
+    makeShellWrapper "${lib.getExe electron}" "$out/bin/vikunja-desktop" \
+      --add-flags "$out/share/lib/vikunja-desktop/resources/app.asar" \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations,WebRTCPipeWireCapturer}}" \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  # Do not attempt generating a tarball for vikunja-frontend again.
+  distPhase = ''
+    true
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "${src.meta.homepage}.git";
+  };
+
+  # The desktop item properties should be kept in sync with data from upstream:
+  desktopItem = makeDesktopItem {
+    name = "vikunja-desktop";
+    exec = executableName;
+    icon = "vikunja";
+    desktopName = "Vikunja Desktop";
+    genericName = "To-Do list app";
+    comment = finalAttrs.meta.description;
+    categories = [
+      "ProjectManagement"
+      "Office"
+    ];
+  };
+
+  meta = with lib; {
+    description = "Desktop App of the Vikunja to-do list app";
+    homepage = "https://vikunja.io/";
+    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kolaente ];
+    mainProgram = "vikunja-desktop";
+    inherit (electron.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index cde985c5b1fb..b3f2b75a538e 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -131,7 +131,10 @@ buildGoModule {
     runHook postInstall
   '';
 
-  passthru.tests.vikunja = nixosTests.vikunja;
+  passthru = {
+    tests.vikunja = nixosTests.vikunja;
+    frontend = frontend;
+  };
 
   meta = {
     changelog = "https://kolaente.dev/vikunja/api/src/tag/v${version}/CHANGELOG.md";
