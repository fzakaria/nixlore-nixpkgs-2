From: "Adas" <adasjusk@oranges.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oranglauncher: init at 10.1.0
Date: Sun, 13 Dec 2026 18:47:34 +0000
Message-ID: <601966.patch.b98de234d3fa@nixpkgs.nixlore.dev>
In-Reply-To: <601966@nixpkgs.nixlore.dev>
References: <601966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601966/commits/b98de234d3fa7f886f60bd1d7e028265d5d3a259
X-GitHub-Login: adasjusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oranglauncher/package.nix | 75 +++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/or/oranglauncher/package.nix

diff --git a/pkgs/by-name/or/oranglauncher/package.nix b/pkgs/by-name/or/oranglauncher/package.nix
new file mode 100644
index 000000000000..d5a51559fbc3
--- /dev/null
+++ b/pkgs/by-name/or/oranglauncher/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  qt6,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "oranglauncher";
+  version = "10.1.0";
+  pyproject = false;
+  src = fetchFromGitHub {
+    owner = "Orang-Studio";
+    repo = "OrangLaunch";
+    tag = finalAttrs.version;
+    hash = "sha256-FFrSEsYsa0+CrUCM2zSav8rdTf7f1sfhl0Plu///TY0=";
+  };
+
+  postPatch = ''
+    substituteInPlace launcher.py \
+      --replace-fail "def check_for_updates():" "def check_for_updates():
+        return False, CURRENT_VERSION, None, None"
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwayland
+    qt6.qtwebengine
+    qt6.qtmultimedia
+  ];
+
+  dependencies = with python3Packages; [
+    pyside6
+    requests
+    pysocks
+    cryptography
+  ];
+
+  dontBuild = true;
+  dontWrapQtApps = true;
+  dontWrapPythonPrograms = true;
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 launcher.py $out/share/oranglauncher/launcher.py
+    cp -r oranglauncher $out/share/oranglauncher/
+    install -Dm644 packaging/assets/oranglauncher.desktop -t $out/share/applications
+    install -Dm644 packaging/assets/oranglauncher-mime.xml $out/share/mime/packages/oranglauncher.xml
+    install -Dm644 oranglauncher/images/orange.png $out/share/icons/hicolor/256x256/apps/oranglauncher.png
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/oranglauncher \
+      --add-flags $out/share/oranglauncher/launcher.py \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      "''${qtWrapperArgs[@]}"
+  '';
+
+  meta = {
+    description = "Modular Minecraft launcher with modpack and profile management";
+    homepage = "https://github.com/Orang-Studio/OrangLaunch";
+    changelog = "https://github.com/Orang-Studio/OrangLaunch/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ adasjusk ];
+    mainProgram = "oranglauncher";
+    platforms = lib.platforms.linux;
+  };
+})
\ No newline at end of file
