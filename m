From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] osu-lazer-bin: move it to osu-lazer directory
Date: Fri, 06 Jan 2023 18:29:25 +0000
Message-ID: <209354.patch.30acf193c544@nixpkgs.nixlore.dev>
In-Reply-To: <209354@nixpkgs.nixlore.dev>
References: <209354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209354/commits/30acf193c544ab3f076c5d612d68005d0baef4f4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/osu-lazer-bin/default.nix | 35 ----------------------------
 pkgs/games/osu-lazer/bin.nix         | 35 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/games/osu-lazer-bin/default.nix
 create mode 100644 pkgs/games/osu-lazer/bin.nix

diff --git a/pkgs/games/osu-lazer-bin/default.nix b/pkgs/games/osu-lazer-bin/default.nix
deleted file mode 100644
index 6ab5c4470106..000000000000
--- a/pkgs/games/osu-lazer-bin/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ appimageTools, lib, fetchurl }:
-
-appimageTools.wrapType2 rec {
-  pname = "osu-lazer-bin";
-  version = "2022.1228.0";
-
-  src = fetchurl {
-    url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
-    sha256 = "sha256-KDJ6HrnGyM6Brtf66C0r+hbSt/stppe+srChtNSoQ9g=";
-  };
-
-  extraPkgs = pkgs: with pkgs; [ icu ];
-
-  extraInstallCommands =
-    let contents = appimageTools.extract { inherit pname version src; };
-    in ''
-      mv -v $out/bin/${pname}-${version} $out/bin/osu\!
-      install -m 444 -D ${contents}/osu\!.desktop -t $out/share/applications
-      for i in 16 32 48 64 96 128 256 512 1024; do
-        install -D ${contents}/osu\!.png $out/share/icons/hicolor/''${i}x$i/apps/osu\!.png
-      done
-    '';
-
-  meta = with lib; {
-    description = "Rhythm is just a *click* away (AppImage version for score submission and multiplayer)";
-    homepage = "https://osu.ppy.sh";
-    license = with licenses; [
-      mit
-      cc-by-nc-40
-      unfreeRedistributable # osu-framework contains libbass.so in repository
-    ];
-    maintainers = [ maintainers.delan ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/games/osu-lazer/bin.nix b/pkgs/games/osu-lazer/bin.nix
new file mode 100644
index 000000000000..6ab5c4470106
--- /dev/null
+++ b/pkgs/games/osu-lazer/bin.nix
@@ -0,0 +1,35 @@
+{ appimageTools, lib, fetchurl }:
+
+appimageTools.wrapType2 rec {
+  pname = "osu-lazer-bin";
+  version = "2022.1228.0";
+
+  src = fetchurl {
+    url = "https://github.com/ppy/osu/releases/download/${version}/osu.AppImage";
+    sha256 = "sha256-KDJ6HrnGyM6Brtf66C0r+hbSt/stppe+srChtNSoQ9g=";
+  };
+
+  extraPkgs = pkgs: with pkgs; [ icu ];
+
+  extraInstallCommands =
+    let contents = appimageTools.extract { inherit pname version src; };
+    in ''
+      mv -v $out/bin/${pname}-${version} $out/bin/osu\!
+      install -m 444 -D ${contents}/osu\!.desktop -t $out/share/applications
+      for i in 16 32 48 64 96 128 256 512 1024; do
+        install -D ${contents}/osu\!.png $out/share/icons/hicolor/''${i}x$i/apps/osu\!.png
+      done
+    '';
+
+  meta = with lib; {
+    description = "Rhythm is just a *click* away (AppImage version for score submission and multiplayer)";
+    homepage = "https://osu.ppy.sh";
+    license = with licenses; [
+      mit
+      cc-by-nc-40
+      unfreeRedistributable # osu-framework contains libbass.so in repository
+    ];
+    maintainers = [ maintainers.delan ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7dce6bc7435a..ff09dacb72eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34208,7 +34208,7 @@ with pkgs;
 
   osu-lazer = callPackage ../games/osu-lazer { };
 
-  osu-lazer-bin = callPackage ../games/osu-lazer-bin { };
+  osu-lazer-bin = callPackage ../games/osu-lazer/bin.nix { };
 
   pro-office-calculator = libsForQt5.callPackage ../games/pro-office-calculator { };
 
