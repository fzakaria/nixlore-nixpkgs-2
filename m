From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookxnote-pro: init at 2.0.0.1112
Date: Sat, 19 Aug 2023 16:59:11 +0000
Message-ID: <250217.patch.b632c5ee3dc5@nixpkgs.nixlore.dev>
In-Reply-To: <250217@nixpkgs.nixlore.dev>
References: <250217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250217/commits/b632c5ee3dc5151e9b6269297e08b57207b16638
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bookxnote-pro/default.nix            | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/misc/bookxnote-pro/default.nix

diff --git a/pkgs/applications/misc/bookxnote-pro/default.nix b/pkgs/applications/misc/bookxnote-pro/default.nix
new file mode 100644
index 000000000000..ac5da06d6f8f
--- /dev/null
+++ b/pkgs/applications/misc/bookxnote-pro/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, stdenv
+, fetchurl
+
+, autoPatchelfHook
+, dpkg
+, wrapQtAppsHook
+, makeDesktopItem
+, copyDesktopItems
+
+, qtmultimedia
+, qtspeech
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bookxnote-pro";
+  version = "2.0.0.1112";
+
+  src = fetchurl {
+    url = "http://www.bookxnote.com/setup/BookxNotePro_ubuntu_amd64-${finalAttrs.version}.deb";
+    hash = "sha256-ZIRxoGvQHXOw0FNzvLB/t+bsRXi5qz9BIt0ioXcNOnk=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    dpkg
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtmultimedia
+    qtspeech
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "BookxNotePro";
+      exec = "BookxNotePro %u";
+      icon = "bxn_pro_logo";
+      comment = finalAttrs.meta.description;
+      desktopName = "BookxNotePro";
+    })
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/app $out/bin
+
+    pushd usr/local/BookxNotePro
+    cp -r emojis lang theme BookxNotePro $out/app
+    install -Dm644 bxn_pro_logo.png $out/share/icons/hicolor/512x512/apps/bxn_pro_logo.png
+    popd
+
+    ln -s $out/app/BookxNotePro $out/bin/BookxNotePro
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A book reader for Linux, an alternative to Marginnote on macOS";
+    homepage = "http://www.bookxnote.com";
+    license = lib.licenses.unfree;
+    mainProgram = "BookxNotePro";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4915ab18a3ae..caf91808de7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4331,6 +4331,8 @@ with pkgs;
 
   bookstack = callPackage ../servers/web-apps/bookstack { };
 
+  bookxnote-pro = libsForQt5.callPackage ../applications/misc/bookxnote-pro { };
+
   boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
 
   boost-build = callPackage ../development/tools/boost-build { };
