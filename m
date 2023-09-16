From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfn-electron: init at 2.0.0
Date: Sat, 16 Sep 2023 14:34:13 +0000
Message-ID: <255489.patch.4a5729ce539e@nixpkgs.nixlore.dev>
In-Reply-To: <255489@nixpkgs.nixlore.dev>
References: <255489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255489/commits/4a5729ce539e9a2d8495c0fdd1d6cc215f5c77df
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gfn-electron/default.nix | 76 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/games/gfn-electron/default.nix

diff --git a/pkgs/games/gfn-electron/default.nix b/pkgs/games/gfn-electron/default.nix
new file mode 100644
index 000000000000..b40daf55072b
--- /dev/null
+++ b/pkgs/games/gfn-electron/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, makeWrapper
+, gitUpdater
+, electron_26
+, imagemagick
+}:
+
+let
+  electron = electron_26;
+in
+buildNpmPackage rec {
+  pname = "gfn-electron";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hmlendea";
+    repo = "gfn-electron";
+    rev = "v${version}";
+    hash = "sha256-iypcQ2Nx+xrB9w8fXJ8I7gduPZ+95sdxLFbDBs//4bY=";
+  };
+
+  npmDepsHash = "sha256-1k2pVVTlP9JpGv4U47aSGXldbCymOTTelUyMn+wXU9A=";
+  makeCacheWritable = true;
+  forceGitDeps = true;
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ imagemagick ];
+
+  buildInputs = [ electron ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/gfn-electron
+    cp -r . $out/share/gfn-electron
+
+    mkdir $out/share/applications
+    mv com.github.hmlendea.geforcenow-electron.desktop $out/share/applications/
+    substituteInPlace \
+        $out/share/applications/com.github.hmlendea.geforcenow-electron.desktop \
+        --replace 'Exec=/opt/geforcenow-electron/geforcenow-electron' 'Exec=${pname}'
+
+    # Generate and install icon files
+    for size in 16 32 48 64 72 96 128 192 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert icon.png -sample "$size"x"$size" \
+        -background white -gravity south -extent "$size"x"$size" \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/nvidia.png
+    done
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/gfn-electron" \
+      --inherit-argv0 \
+      --add-flags "$out/share/gfn-electron" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland --ozone-platform-hint=auto}}"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/hmlendea/gfn-electron";
+    description = "Unofficial Linux Desktop client for Nvidia's GeForce NOW game streaming service";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dsuetin ];
+    mainProgram = "gfn-electron";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6934627702a0..e47def44be18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1819,6 +1819,8 @@ with pkgs;
 
   github-copilot-cli = callPackage ../tools/misc/github-copilot-cli { };
 
+  gfn-electron = callPackage ../games/gfn-electron { };
+
   gfshare = callPackage ../tools/security/gfshare { };
 
   gh-actions-cache = callPackage ../tools/misc/gh-actions-cache { };
