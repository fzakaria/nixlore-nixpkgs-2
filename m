From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tiatracker: init at 1.3
Date: Tue, 08 Feb 2022 16:46:02 +0000
Message-ID: <158645.patch.bce92a4ff984@nixpkgs.nixlore.dev>
In-Reply-To: <158645@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645/commits/bce92a4ff984a4900f72d85180693807876c7ec5
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/tiatracker/default.nix | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/audio/tiatracker/default.nix

diff --git a/pkgs/applications/audio/tiatracker/default.nix b/pkgs/applications/audio/tiatracker/default.nix
new file mode 100644
index 000000000000..d09b2452c8f4
--- /dev/null
+++ b/pkgs/applications/audio/tiatracker/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, mkDerivation
+, fetchFromBitbucket
+, makeDesktopItem
+, copyDesktopItems
+, qmake
+, qtbase
+, SDL2
+}:
+
+let
+  description = "Music tracker for making Atari VCS 2600 music";
+  desktopItem = makeDesktopItem {
+    name = "TIATracker";
+    desktopName = "TIATracker";
+    comment = description;
+    exec = "TIATracker";
+    icon = "tiatracker";
+    type = "Application";
+    categories = "AudioVideo;AudioVideoEditing;";
+    extraEntries = "Keywords=tracker;music;";
+  };
+
+in mkDerivation rec {
+  pname = "tiatracker";
+  version = "1.3";
+
+  src = fetchFromBitbucket {
+    owner = "kylearan";
+    repo = "tiatracker";
+    rev = "ca0bb54ef67d2614f7a0fd70a3c912782d673af3";
+    sha256 = "sha256-koQJTCqJD12KRdtE9C17f9qTyyRyHebnrpSwyZyO8wo=";
+  };
+
+  # Fix darwin
+  postPatch = ''
+    substituteInPlace TIATracker.pro \
+      --replace 'linux:' 'unix:'
+  '';
+
+  nativeBuildInputs = [
+    qmake
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    qtbase
+    SDL2
+  ];
+
+  desktopItems = [ desktopItem ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 TIATracker $out/bin/TIATracker
+    install -Dm644 manual/tt_icon.png $out/share/icons/hicolor/256x256/tiatracker.png
+    install -Dm644 data/keymap.cfg $out/share/tiatracker/keymap.cfg.sample
+    cp -r songs $out/share/tiatracker/songs
+    install -Dm644 data/TIATracker_manual.pdf $out/share/doc/tiatracker/TIATracker_manual.pdf
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    inherit description;
+    inherit (src.meta) homepage;
+    license = with licenses; [ gpl2Only asl20 ];
+    maintainers = with maintainers; [ fgaz ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e9f41a0506b..2f6493e5991f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29311,6 +29311,8 @@ with pkgs;
 
   thunderbolt = callPackage ../os-specific/linux/thunderbolt {};
 
+  tiatracker = libsForQt5.callPackage ../applications/audio/tiatracker { };
+
   ticpp = callPackage ../development/libraries/ticpp { };
 
   ticker = callPackage ../applications/misc/ticker {
