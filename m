From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatall: init at 1.54.83
Date: Tue, 12 Sep 2023 17:59:44 +0000
Message-ID: <254797.patch.d97d10ed42c8@nixpkgs.nixlore.dev>
In-Reply-To: <254797@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797/commits/d97d10ed42c813e5311987aee6c4ec0a10599516
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatall/package.nix | 96 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 ++
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ch/chatall/package.nix

diff --git a/pkgs/by-name/ch/chatall/package.nix b/pkgs/by-name/ch/chatall/package.nix
new file mode 100644
index 000000000000..fb24df719f7e
--- /dev/null
+++ b/pkgs/by-name/ch/chatall/package.nix
@@ -0,0 +1,96 @@
+{ lib
+, fetchFromGitHub
+, buildNpmPackage
+, makeDesktopItem
+, nix-update-script
+
+, copyDesktopItems
+, electron
+, icoutils
+, jq
+, makeWrapper
+, moreutils
+}:
+
+buildNpmPackage rec {
+  pname = "chatall";
+  version = "1.54.83";
+
+  src = fetchFromGitHub {
+    owner = "sunner";
+    repo = "ChatAll";
+    rev = "v${version}";
+    hash = "sha256-TrtFSGYxiG5vsBNqtvg/vQhaEgZdFPb6I5MWjVDB988=";
+  };
+
+  npmDepsHash = "sha256-gWr2Y9ya2LSj0rZuqFOubNXQkb+zBc2dIErO1GK7Yd0=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    icoutils
+    makeWrapper
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = true;
+  };
+
+  makeCacheWritable = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "ChatALL";
+      exec = "chatall";
+      icon = "chatall";
+      comment = meta.description;
+      categories = [ "Utility" "Chat" ];
+    })
+  ];
+
+  postPatch = ''
+    ${lib.getExe jq} '.main = "dist_electron/bundled/index.js" |
+      del(.dependencies."electron-builder")' \
+      package.json | ${lib.getExe' moreutils "sponge"} package.json
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    npx vue-cli-service electron:build --dir \
+      -c.electronDist=${electron}/libexec/electron \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/lib/chatall
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/lib/chatall
+
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    icotool -x -i 1 -o $out/share/icons/hicolor/256x256/apps/chatall.png src/assets/icon.ico
+
+    makeWrapper ${lib.getExe electron} $out/bin/chatall \
+      --add-flags $out/share/lib/chatall/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Chat with all AI bots concurrently, discover the best";
+    homepage = "https://github.com/sunner/ChatALL";
+    license = licenses.asl20;
+    inherit (electron.meta) platforms;
+    mainProgram = "chatall";
+    maintainers = with maintainers; [ paveloom ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 103e35ddfcb1..8a527b43fe5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42124,6 +42124,10 @@ with pkgs;
 
   code-maat = callPackage ../development/tools/code-maat {};
 
+  chatall = callPackage ../by-name/ch/chatall/package.nix {
+    electron = electron_26;
+  };
+
   mdhtml = callPackage ../tools/text/mdhtml { };
 
   insulator2 = callPackage ../applications/misc/insulator2 {};
