From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goverlay: init at 0.5
Date: Sat, 01 May 2021 18:39:10 +0000
Message-ID: <121418.patch.739fdc07f021@nixpkgs.nixlore.dev>
In-Reply-To: <121418@nixpkgs.nixlore.dev>
References: <121418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121418/commits/739fdc07f021989905c01028acfb9723bda85f50
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/goverlay/default.nix      | 119 ++++++++++++++++++
 .../graphics/goverlay/find-in-path.patch      |  22 ++++
 .../goverlay/find-xdg-data-files.patch        |  40 ++++++
 .../fix-previews-without-mangohud.patch       |  22 ++++
 4 files changed, 203 insertions(+)
 create mode 100644 pkgs/tools/graphics/goverlay/default.nix
 create mode 100644 pkgs/tools/graphics/goverlay/find-in-path.patch
 create mode 100644 pkgs/tools/graphics/goverlay/find-xdg-data-files.patch
 create mode 100644 pkgs/tools/graphics/goverlay/fix-previews-without-mangohud.patch

diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
new file mode 100644
index 000000000000..9e86eb9fff39
--- /dev/null
+++ b/pkgs/tools/graphics/goverlay/default.nix
@@ -0,0 +1,119 @@
+{ lib
+, writeScriptBin
+, bash
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, fpc
+, lazarus-qt
+, qt5
+, libX11
+, libqt5pas
+, coreutils
+, git
+, gnugrep
+, libnotify
+, mesa-demos
+, polkit
+, procps
+, systemd
+, vulkan-tools
+, which
+}:
+
+let
+  # Finds data files using the XDG Base Directory Specification
+  # See https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html
+  find-xdg-data-files = writeScriptBin "find-xdg-data-files" ''
+    #!${bash}/bin/sh
+    IFS=:
+    for xdg_data_dir in ''${XDG_DATA_HOME:-$HOME/.local/share}:''${XDG_DATA_DIRS:-/usr/local/share:/usr/share}; do
+      if [ -f "$xdg_data_dir/$1" ]; then
+        echo "$xdg_data_dir/$1"
+      fi
+    done
+  '';
+in stdenv.mkDerivation rec {
+  pname = "goverlay";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "benjamimgois";
+    repo = pname;
+    rev = version;
+    hash = "sha256-qS0GY2alUBfkmT20oegGpkhVkK+ZOUkJCPSV/wt0ZUA=";
+  };
+
+  patches = [
+    # Find replay-sorcery in PATH
+    # See https://github.com/benjamimgois/goverlay/pull/123
+    (fetchpatch {
+      url = "https://github.com/benjamimgois/goverlay/commit/09da4db26196f42578b11bd6541be5ede1125cdf.patch";
+      sha256 = "sha256-qYxAe5okKwRfmk7IBVq0nl6RUddKjge+TKzah+0VfeQ=";
+    })
+
+    # Support running previews without MangoHud
+    # See https://github.com/benjamimgois/goverlay/pull/124
+    (fetchpatch {
+      url = "https://github.com/benjamimgois/goverlay/commit/1a7e9eee5113c45e93000dfd41f79b36fd169475.patch";
+      sha256 = "sha256-qTRuULv/NLuZLdejC34JS1T+jKvdRyVQSzCBXtOaRME=";
+    })
+
+    # Find MangoHud & vkBasalt Vulkan layers using the XDG Base Directory Specification
+    ./find-xdg-data-files.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace 'prefix = /usr/local' "prefix = $out"
+
+    substituteInPlace overlayunit.pas \
+      --replace '/usr/share/icons/hicolor/128x128/apps/goverlay.png' "$out/share/icons/hicolor/128x128/apps/goverlay.png"
+  '';
+
+  nativeBuildInputs = [
+    fpc
+    lazarus-qt
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libX11
+    libqt5pas
+  ];
+
+  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
+
+  buildPhase = ''
+    HOME=$(mktemp -d) lazbuild --lazarusdir=${lazarus-qt}/share/lazarus -B goverlay.lpi
+  '';
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [
+      bash
+      coreutils
+      find-xdg-data-files
+      git
+      gnugrep
+      libnotify
+      mesa-demos
+      polkit
+      procps
+      systemd
+      vulkan-tools
+      which
+    ]}"
+
+    # Force xcb since libqt5pas doesn't support Wayland
+    # See https://github.com/benjamimgois/goverlay/issues/107
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
+  meta = with lib; {
+    description = "An opensource project that aims to create a Graphical UI to help manage Linux overlays";
+    homepage = "https://github.com/benjamimgois/goverlay";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ metadark ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/graphics/goverlay/find-in-path.patch b/pkgs/tools/graphics/goverlay/find-in-path.patch
new file mode 100644
index 000000000000..1b9f9d98efa3
--- /dev/null
+++ b/pkgs/tools/graphics/goverlay/find-in-path.patch
@@ -0,0 +1,22 @@
+diff --git a/overlayunit.pas b/overlayunit.pas
+index c472e06..59f6a81 100644
+--- a/overlayunit.pas
++++ b/overlayunit.pas
+@@ -4907,7 +4907,7 @@ begin
+    //Determine replay-sorcery dependency staus
+ 
+             //locate replay-sorcey and store result in tmp folder
+-            RunCommand('bash -c ''find /usr/bin/replay-sorcery >> /tmp/goverlay/dependency_replay''', s);
++            RunCommand('bash -c ''which replay-sorcery >> /tmp/goverlay/dependency_replay''', s);
+ 
+             // Assign Text file dependency_replay to variable replayVAR
+             AssignFile(replayVAR, '/tmp/goverlay/dependency_replay');
+@@ -4916,7 +4916,7 @@ begin
+             CloseFile(replayVAR);
+ 
+             // Read String and store value on replaydependencyVALUE based on result
+-            if replaySTR = '/usr/bin/replay-sorcery' then
++            if replaySTR <> '' then
+                replaydependencyVALUE := 1
+                else
+                replaydependencyVALUE := 0;
diff --git a/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch b/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch
new file mode 100644
index 000000000000..862e4c3903cb
--- /dev/null
+++ b/pkgs/tools/graphics/goverlay/find-xdg-data-files.patch
@@ -0,0 +1,40 @@
+diff --git a/overlayunit.pas b/overlayunit.pas
+index 59f6a81..a096543 100644
+--- a/overlayunit.pas
++++ b/overlayunit.pas
+@@ -4871,7 +4871,7 @@ begin
+    //Determine Mangohud dependency status
+ 
+           //locate MangoHud and store result in tmp folder
+-          RunCommand('bash -c ''find /usr/share/vulkan/implicit_layer.d/MangoHud.json >> /tmp/goverlay/dependency_mangohud''', s);
++          RunCommand('bash -c ''find-xdg-data-files vulkan/implicit_layer.d/MangoHud.json >> /tmp/goverlay/dependency_mangohud''', s);
+ 
+           // Assign Text file dependency_mangohud to variable mangohudVAR
+           AssignFile(mangohudVAR, '/tmp/goverlay/dependency_mangohud');
+@@ -4880,7 +4880,7 @@ begin
+           CloseFile(mangohudVAR);
+ 
+           // Read String and store value on mangohuddependencyVALUE based on result
+-          if mangohudSTR = '/usr/share/vulkan/implicit_layer.d/MangoHud.json' then
++          if mangohudSTR <> '' then
+           mangohuddependencyVALUE := 1
+           else
+           mangohuddependencyVALUE := 0;
+@@ -4889,7 +4889,7 @@ begin
+    //Determine vkBasalt dependency staus
+ 
+            //locate vkBasalt and store result in tmp folder
+-           RunCommand('bash -c ''find /usr/share/vulkan/implicit_layer.d/vkBasalt.json >> /tmp/goverlay/dependency_vkbasalt''', s);
++           RunCommand('bash -c ''find-xdg-data-files vulkan/implicit_layer.d/vkBasalt.json >> /tmp/goverlay/dependency_vkbasalt''', s);
+ 
+            // Assign Text file dependency_mangohud to variable mangohudVAR
+            AssignFile(vkbasaltVAR, '/tmp/goverlay/dependency_vkbasalt');
+@@ -4898,7 +4898,7 @@ begin
+            CloseFile(vkbasaltVAR);
+ 
+            // Read String and store value on vkbasaltdependencyVALUE based on result
+-           if vkbasaltSTR = '/usr/share/vulkan/implicit_layer.d/vkBasalt.json' then
++           if vkbasaltSTR <> '' then
+            vkbasaltdependencyVALUE := 1
+            else
+            vkbasaltdependencyVALUE := 0;
diff --git a/pkgs/tools/graphics/goverlay/fix-previews-without-mangohud.patch b/pkgs/tools/graphics/goverlay/fix-previews-without-mangohud.patch
new file mode 100644
index 000000000000..ae9ebbc6bfa8
--- /dev/null
+++ b/pkgs/tools/graphics/goverlay/fix-previews-without-mangohud.patch
@@ -0,0 +1,22 @@
+diff --git a/overlayunit.pas b/overlayunit.pas
+index a096543..6278440 100644
+--- a/overlayunit.pas
++++ b/overlayunit.pas
+@@ -4689,11 +4689,12 @@ end;
+ 
+ procedure Tgoverlayform.runBitBtnClick(Sender: TObject);
+ begin
+-
+-     //Run vkcube and glxgears
+-     RunCommand('bash -c ''ENABLE_VKBASALT=1 mangohud vkcube & mangohud glxgears''', s);
+-
+-    end;
++    //Run vkcube and glxgears
++    if mangohuddependencyVALUE=1 then
++        RunCommand('bash -c ''ENABLE_VKBASALT=1 mangohud vkcube & mangohud glxgears''', s)
++    else
++        RunCommand('bash -c ''ENABLE_VKBASALT=1 vkcube & glxgears''', s)
++end;
+ 
+ 
+ procedure Tgoverlayform.aboutBitBtnClick(Sender: TObject);
