From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdlauncher: init at 1.1.30
Date: Wed, 19 Jul 2023 00:44:44 +0000
Message-ID: <244249.patch.a4912530171b@nixpkgs.nixlore.dev>
In-Reply-To: <244249@nixpkgs.nixlore.dev>
References: <244249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244249/commits/a4912530171b42d40ca026f2ca1563f2b13f4531
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gdlauncher/default.nix | 70 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/games/gdlauncher/default.nix

diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
new file mode 100644
index 000000000000..3d7bab528c32
--- /dev/null
+++ b/pkgs/games/gdlauncher/default.nix
@@ -0,0 +1,70 @@
+{ fetchFromGitHub, buildNpmPackage, makeDesktopItem, lib,
+  electron_19,
+  nodejs,
+  gnat13,
+  rustup,
+  python311
+}:
+let
+  nodejs' = nodejs.overrideAttrs (oldAttrs: {
+    name = "nodejs-16.13.1";
+    version = "16.13.1";
+  });
+in
+buildNpmPackage rec {
+  pname = "gdlauncher";
+  version = "1.1.30";
+  src = fetchFromGitHub {
+    owner = "gorilla-devs";
+    repo = "${pname}";
+    rev = "v${version}";
+    hash = "sha256-TH7k2nnpCOTEsP5Doo2EmWDH9weGrlvcBhymicPkGjs=";
+  };
+
+  nativeBuildInputs = [ gnat13 rustup nodejs' (python311.withPackages(ps: with ps; [ distutils_extra ])) ];
+
+  forceGitDeps = true;
+  makeCacheWritable = true;
+  dontNpmBuild = true;
+  NODE_OPTIONS = "--openssl-legacy-provider";
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  npmFlags = [ "--legacy-peer-deps" "--ignore-scripts" ];
+  npmDepsHash = "sha256-br1Mast/0UYW3nPC/vgkfXDqESbDfEYOwrimU8v+9W0=";
+  npmBuildScript = "release";
+
+  desktopItem = makeDesktopItem {
+    name = "gdlauncher";
+    exec = "gdlauncher";
+    icon = "gdlauncher";
+    desktopName = "GDLauncher";
+    comment = meta.description;
+    categories = [ "Game" ];
+    mimeTypes = [ "x-scheme-handler/gdlauncher" ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/gdlauncher
+    cp -r src public $out/lib/node_modules/gdlauncher/
+
+    install -Dm644 public/icon.png $out/share/icons/hicolor/256x256/apps/gdlauncher.png
+
+    ln -s $out/lib/
+
+    makeWrapper '${electron_19}/bin/electron' $out/bin/gdlauncher \
+      --add-flags $out/lib/node_modules/gdlauncher/src
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A simple, yet powerful Minecraft custom launcher with a strong focus on the user experience";
+    homepage = "https://gdlauncher.com/";
+    changelog = "https://github.com/gorilla-devs/GDLauncher/releases/tag/v${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ PassiveLemon ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 523be31c5a0b..affcf6126728 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41376,4 +41376,6 @@ with pkgs;
   waylyrics = callPackage ../applications/audio/waylyrics { };
 
   gitrs = callPackage ../tools/misc/gitrs { };
+
+  gdlauncher = callPackage ../games/gdlauncher { };
 }
