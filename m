From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx-redux: init at 0093bea292920f1d1c3eb7515026b4153fe2e926
Date: Mon, 24 Apr 2023 15:42:51 +0000
Message-ID: <227972.patch.622c54da3bd7@nixpkgs.nixlore.dev>
In-Reply-To: <227972@nixpkgs.nixlore.dev>
References: <227972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227972/commits/622c54da3bd787b9e2b67cb7ad636e7a75b91f85
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/pcsx-redux/default.nix          | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/emulators/pcsx-redux/default.nix

diff --git a/pkgs/applications/emulators/pcsx-redux/default.nix b/pkgs/applications/emulators/pcsx-redux/default.nix
new file mode 100644
index 000000000000..8f858116b493
--- /dev/null
+++ b/pkgs/applications/emulators/pcsx-redux/default.nix
@@ -0,0 +1,76 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, zlib
+, pkg-config
+, libuv
+, curl
+, ffmpeg
+, glfw
+, capstone
+, freetype
+, libX11
+, imagemagick
+, libpulseaudio
+, alsa-lib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pcsx-redux";
+  version = "unstable-2023-04-18";
+
+  src = fetchFromGitHub {
+    owner = "grumpycoders";
+    repo = "pcsx-redux";
+    fetchSubmodules = true;
+    rev = "0093bea292920f1d1c3eb7515026b4153fe2e926";
+    hash = "sha256-Mwg4jAve0nLuODV/8JO4t5akswi3/qRU/Q5UihJnbps=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    imagemagick
+    libX11
+    freetype
+    capstone
+    glfw
+    ffmpeg
+    curl
+    libuv
+    zlib
+  ];
+
+  # A dependency in third_party (miniaudio) tries to load audio backends on
+  # demand, by querying dynamic libraries at runtime. Patch the paths to point
+  # at ALSA and PulseAudio backends so that it has a chance of finding them, say
+  # on NixOS. There are more backends, such as OSS and JACK. I guess we can add
+  # these on demand in the future.
+  postPatch = lib.optionalString stdenv.isLinux ''
+    substituteInPlace third_party/miniaudio/miniaudio.h \
+      --replace 'libasound.so' '${alsa-lib}/lib/libasound.so'
+    substituteInPlace third_party/miniaudio/extras/miniaudio_split/miniaudio.c \
+      --replace 'libasound.so' '${alsa-lib}/lib/libasound.so'
+    substituteInPlace third_party/miniaudio/miniaudio.h \
+      --replace 'libpulse.so' '${libpulseaudio}/lib/libpulse.so'
+    substituteInPlace third_party/miniaudio/extras/miniaudio_split/miniaudio.c \
+      --replace 'libpulse.so' '${libpulseaudio}/lib/libpulse.so'
+  '';
+
+  # Fails with -Wformat-security: https://github.com/grumpycoders/pcsx-redux/issues/1250
+  hardeningDisable = [ "format" ];
+
+  # DESTDIR defauts to /usr/local. Yeah, I know that we're not supposed to set
+  # this (https://github.com/NixOS/nixpkgs/issues/65718) but I think we have to
+  # because this repo doesn't use configure (so no --prefix) nor does it leave
+  # DESTDIR unset.
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    description = "This is yet another fork of the Playstation emulator, PCSX";
+    maintainers = with maintainers; [ fuuzetsu ];
+
+    license = licenses.gpl2Only;
+    platforms = platforms.x86_64;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f07a1c9cd250..31411e65c8b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2290,6 +2290,8 @@ with pkgs;
 
   pcsxr = callPackage ../applications/emulators/pcsxr { };
 
+  pcsx-redux = callPackage ../applications/emulators/pcsx-redux { };
+
   ppsspp = callPackage ../applications/emulators/ppsspp { };
 
   ppsspp-sdl = ppsspp;
