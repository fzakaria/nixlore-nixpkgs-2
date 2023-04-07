From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek: init at 1.3.1
Date: Fri, 07 Apr 2023 16:03:31 +0000
Message-ID: <225175.patch.afa0befcdc80@nixpkgs.nixlore.dev>
In-Reply-To: <225175@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175/commits/afa0befcdc8094ae9d22a5863e0db4667fecccfe
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/sleek/default.nix    | 90 +++++++++++++++++++
 .../office/sleek/package.json.patch           | 16 ++++
 .../office/sleek/sleek.desktop.patch          | 13 +++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 121 insertions(+)
 create mode 100644 pkgs/applications/office/sleek/default.nix
 create mode 100644 pkgs/applications/office/sleek/package.json.patch
 create mode 100644 pkgs/applications/office/sleek/sleek.desktop.patch

diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
new file mode 100644
index 000000000000..3ab275c656c6
--- /dev/null
+++ b/pkgs/applications/office/sleek/default.nix
@@ -0,0 +1,90 @@
+{ mkYarnPackage
+, fetchFromGitHub
+, electron_18
+, wrapGAppsHook
+, nix-update-script
+, lib
+}:
+
+mkYarnPackage rec {
+  pname = "sleek";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ransome1";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-j5T4StCcHtNHEn0VycPJlX/w+F0jZYBPEgHI/n5nGiI=";
+  };
+
+  packageJSONDir = src;
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  patches = [
+    ./package.json.patch
+    ./sleek.desktop.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src/scss/style.scss --replace '../../node_modules' $node_modules
+    substituteInPlace package.json \
+      --replace 'yarn' 'yarn --offline' \
+      --replace 'electron-builder' 'electron-builder -c.electronDist=${electron_18}/lib/electron -c.electronVersion=${electron_18.version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build:linux
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    pushd deps/sleek
+
+    yarn --offline test
+    yarn --offline test1
+
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -vp  $out/opt/sleek $out/share/{icons,applications}
+
+    cp -r deps/sleek/dist/linux-unpacked/{locales,resources{,.pak}} $out/opt/sleek
+    makeWrapper '${electron_18}/bin/electron' "$out/bin/sleek" \
+      --add-flags $out/opt/sleek/resources/app.asar
+
+    cp deps/sleek/snap/gui/sleek.desktop $out/share/applications/
+
+    for icon in deps/sleek/assets/icons/*.png
+    do
+      basename=$(basename $icon)
+      size=''${basename%.png}
+      install -vD $icon $out/share/icons/hicolor/$size/apps/sleek.png
+    done
+
+    runHook postInstall
+  '';
+
+  doDist = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/ransome1/sleek";
+    description = "A GUI todo.txt manager";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ annaaurora ];
+  };
+}
diff --git a/pkgs/applications/office/sleek/package.json.patch b/pkgs/applications/office/sleek/package.json.patch
new file mode 100644
index 000000000000..339d1a9b95dc
--- /dev/null
+++ b/pkgs/applications/office/sleek/package.json.patch
@@ -0,0 +1,16 @@
+diff --git a/package.json b/package.json
+index 66b30a9..dfd2a51 100755
+--- a/package.json
++++ b/package.json
+@@ -46,10 +46,7 @@
+       "icon": "assets/icons/sleek.png",
+       "category": "ProjectManagement",
+       "target": [
+-        "deb",
+-        "freebsd",
+-        "rpm",
+-        "AppImage"
++        "dir"
+       ]
+     },
+     "mac": {
diff --git a/pkgs/applications/office/sleek/sleek.desktop.patch b/pkgs/applications/office/sleek/sleek.desktop.patch
new file mode 100644
index 000000000000..c72cb5ac231d
--- /dev/null
+++ b/pkgs/applications/office/sleek/sleek.desktop.patch
@@ -0,0 +1,13 @@
+diff --git a/snap/gui/sleek.desktop b/snap/gui/sleek.desktop
+index ce43c15..1539382 100755
+--- a/snap/gui/sleek.desktop
++++ b/snap/gui/sleek.desktop
+@@ -3,7 +3,7 @@ Name=sleek
+ Exec=sleek %U
+ Terminal=false
+ Type=Application
+-Icon=${SNAP}/meta/gui/icon.png
++Icon=sleek
+ StartupWMClass=sleek
+ Comment=todo.txt manager for Linux, free and open-source (FOSS)
+ Categories=ProjectManagement
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53a4d1b299fe..9ca373c37536 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30896,6 +30896,8 @@ with pkgs;
 
   slack-term = callPackage ../applications/networking/instant-messengers/slack-term { };
 
+  sleek = callPackage ../applications/office/sleek { };
+
   sleep-on-lan = callPackage ../tools/networking/sleep-on-lan { };
 
   slweb = callPackage ../applications/misc/slweb { };
