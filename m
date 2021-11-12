From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: init at 2.16.32
Date: Fri, 12 Nov 2021 20:41:54 +0000
Message-ID: <145678.patch.33a87ecbbd1a@nixpkgs.nixlore.dev>
In-Reply-To: <145678@nixpkgs.nixlore.dev>
References: <145678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145678/commits/33a87ecbbd1a0895e20f0e3eca3b1557f7bc32f0
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/beeper/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/beeper/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
new file mode 100644
index 000000000000..101877861d87
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/beeper/default.nix
@@ -0,0 +1,38 @@
+{ lib, fetchurl, appimageTools }:
+appimageTools.wrapType2 rec {
+  name = "beeper";
+  version = "2.16.32";
+
+  src = fetchurl {
+    url = "https://download.beeper.com/linux/appimage/x64";
+    sha256 = "sha256-YkvRsdiKgm9hlcepzuSiOi3B7yV0cgeCodmACKfZbAk=";
+  };
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extractType2 { inherit name src; };
+      installIcon = size: ''
+        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/${size}x${size}/apps/beeper.png \
+          $out/share/icons/hicolor/${size}x${size}/apps/beeper.png
+      '';
+    in
+    ''
+      install -Dm444 ${appimageContents}/beeper.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/beeper.desktop \
+        --replace 'Exec=AppRun --no-sandbox' 'Exec=${name}'
+      ${lib.concatMapStringsSep "\n" installIcon (map toString [16 32 48 64 128 256 512 1024 ])}
+    '';
+
+  meta = with lib; {
+    homepage = "https://www.beeper.com/";
+    description = "Unified chat app";
+    longDescription = ''
+      A single app to chat on iMessage, WhatsApp, and 13 other networks. You
+      can search, prioritize, and mute messages. And with a unified inbox,
+      you'll never miss a message again.
+    '';
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ sumnerevans ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90ff1bfbf104..158696eb9cf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23982,6 +23982,8 @@ with pkgs;
 
   bchoppr = callPackage ../applications/audio/bchoppr { };
 
+  beeper = callPackage ../applications/networking/instant-messengers/beeper { };
+
   berry = callPackage ../applications/window-managers/berry { };
 
   bespokesynth = callPackage ../applications/audio/bespokesynth { };
