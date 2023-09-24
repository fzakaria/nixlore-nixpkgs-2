From: "ardishco" <109692107+ardishco-the-great@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Delete pkgs/games/clonehero/default.nix
Date: Sun, 24 Sep 2023 17:19:14 +0000
Message-ID: <257110.patch.a678f1d5346b@nixpkgs.nixlore.dev>
In-Reply-To: <257110@nixpkgs.nixlore.dev>
References: <257110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257110/commits/a678f1d5346b30f9f0cc3eea3934bca0bf4cbc6a
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my commit message was written absent-mindedly, so the new commit's title should be compliant with the contribution guidelines.
---
 pkgs/games/clonehero/default.nix | 120 -------------------------------
 1 file changed, 120 deletions(-)
 delete mode 100644 pkgs/games/clonehero/default.nix

diff --git a/pkgs/games/clonehero/default.nix b/pkgs/games/clonehero/default.nix
deleted file mode 100644
index 52a179c02ddb..000000000000
--- a/pkgs/games/clonehero/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, autoPatchelfHook
-, gtk3
-, zlib
-, alsa-lib
-, dbus
-, libXcursor
-, libXext
-, libXi
-, libXinerama
-, libxkbcommon
-, libXrandr
-, libXScrnSaver
-, libXxf86vm
-, udev
-, vulkan-loader # (not used by default, enable in settings menu)
-, wayland # (not used by default, enable with SDL_VIDEODRIVER=wayland - doesn't support HiDPI)
-, makeDesktopItem
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clonehero";
-  version = "1.0.0.4080";
-
-  src = fetchurl {
-    url = "https://github.com/clonehero-game/releases/releases/download/V1.0.0.4080/CloneHero-linux.tar.xz";
-    hash = "sha256-YWLV+wgQ9RfKRSSWh/x0PMjB6tFA4YpHb9WtYOOgZZI=";
-  };
-
-  outputs = [ "out" "doc" ];
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  buildInputs = [
-    # Load-time libraries (loaded from DT_NEEDED section in ELF binary)
-    alsa-lib
-    gtk3
-    stdenv.cc.cc.lib
-    zlib
-
-    # Run-time libraries (loaded with dlopen)
-    dbus
-    libXcursor
-    libXext
-    libXi
-    libXinerama
-    libxkbcommon
-    libXrandr
-    libXScrnSaver
-    libXxf86vm
-    udev
-    vulkan-loader
-    wayland
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = "clonehero";
-    desktopName = "Clone Hero";
-    comment = finalAttrs.meta.description;
-    icon = "clonehero";
-    exec = "clonehero";
-    categories = [ "Game" ];
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 clonehero "$out/bin/clonehero"
-    install -Dm644 UnityPlayer.so "$out/libexec/clonehero/UnityPlayer.so"
-
-    mkdir -p "$out/share/pixmaps"
-    cp -r clonehero_Data "$out/share/clonehero"
-    ln -s "$out/share/clonehero" "$out/bin/clonehero_Data"
-    ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/pixmaps/clonehero.png"
-    install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"
-
-    mkdir -p "$doc/share/doc/clonehero"
-    cp -r CLONE_HERO_MANUAL.{pdf,txt} Custom EULA.txt THIRDPARTY.txt "$doc/share/doc/clonehero"
-
-    runHook postInstall
-  '';
-
-  # Patch required run-time libraries as load-time libraries
-  #
-  # Libraries found with:
-  # > strings UnityPlayer.so | grep '\.so'
-  # and:
-  # > LD_DEBUG=libs clonehero
-  postFixup = ''
-    patchelf \
-      --add-needed libasound.so.2 \
-      --add-needed libdbus-1.so.3 \
-      --add-needed libpthread.so.0 \
-      --add-needed libudev.so.1 \
-      --add-needed libvulkan.so.1 \
-      --add-needed libwayland-client.so.0 \
-      --add-needed libwayland-cursor.so.0 \
-      --add-needed libwayland-egl.so.1 \
-      --add-needed libX11.so.6 \
-      --add-needed libXcursor.so.1 \
-      --add-needed libXext.so.6 \
-      --add-needed libXi.so.6 \
-      --add-needed libXinerama.so.1 \
-      --add-needed libxkbcommon.so.0 \
-      --add-needed libXrandr.so.2 \
-      --add-needed libXss.so.1 \
-      --add-needed libXxf86vm.so.1 \
-      "$out/libexec/clonehero/UnityPlayer.so"
-  '';
-
-  meta = with lib; {
-    description = "Clone of Guitar Hero and Rockband-style games";
-    homepage = "https://clonehero.net";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ kira-bruneau syboxez ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
