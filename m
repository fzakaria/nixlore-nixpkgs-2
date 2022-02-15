From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soundux: init at 0.2.7
Date: Tue, 15 Feb 2022 15:42:17 +0000
Message-ID: <160181.patch.ee6da3a57824@nixpkgs.nixlore.dev>
In-Reply-To: <160181@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181/commits/ee6da3a578246efa5482a4efdced14d043f32553
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

soundux: made it work(?)

soundux: added desktop file

soundux: formatting
---
 pkgs/applications/audio/soundux/default.nix | 83 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/audio/soundux/default.nix

diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
new file mode 100644
index 000000000000..75fc9227dd02
--- /dev/null
+++ b/pkgs/applications/audio/soundux/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, pkg-config
+, makeWrapper
+, wrapGAppsHook
+, libappindicator-gtk3
+, openssl
+, pipewire
+, pulseaudio
+, webkitgtk
+, xorg
+, libpulseaudio
+, libwnck3
+, makeDesktopItem
+, downloaderSupport ? true
+, ffmpeg
+, youtube-dl
+}:
+
+let
+  downloaderPath = lib.makeBinPath [ ffmpeg youtube-dl ];
+  # Soundux loads pipewire, pulse and libwnck optionally during runtime
+  dynamicLibraries = lib.makeLibraryPath [ libpulseaudio pipewire libwnck3 ];
+in
+stdenv.mkDerivation rec {
+  pname = "soundux";
+  version = "0.2.7";
+
+  src = fetchFromGitHub {
+    owner = "Soundux";
+    repo = "Soundux";
+    rev = version;
+    fetchSubmodules = true;
+    sha256 = "15kd9vl7inn8zm5cqzjkb6zb9xk2xxwpkm7fx1za3dy9m61sq839";
+  };
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  dontWrapGApps = true;
+
+  installPhase = ''
+    mkdir -p $out/opt $out/bin $out/share
+    cp -r dist soundux-${version} $out/opt
+    ln -s "${desktopItem}/share/applications" $out/share/
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    desktopName = "Soundux";
+    genericName = meta.description;
+    categories = [ "Audio" ];
+  };
+
+  postFixup = ''
+    makeWrapper $out/opt/soundux-${version} $out/bin/soundux \
+      --prefix LD_LIBRARY_PATH ":" ${dynamicLibraries} \
+      "''${gappsWrapperArgs[@]}" \
+      ${lib.optionalString downloaderSupport "--prefix PATH \":\" " + downloaderPath}
+  '';
+
+  nativeBuildInputs = [ cmake ninja pkg-config makeWrapper wrapGAppsHook ];
+  buildInputs = [
+    libappindicator-gtk3
+    openssl
+    pipewire
+    pulseaudio
+    webkitgtk
+    xorg.libX11
+    xorg.libXtst
+  ];
+
+  meta = with lib; {
+    homepage = "https://soundux.rocks/";
+    description = "A cross-platform soundboard";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23880ad0816b..2d4fb251c3b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10417,6 +10417,8 @@ with pkgs;
 
   srsran = callPackage ../applications/radio/srsran {  };
 
+  soundux = callPackage ../applications/audio/soundux { };
+
   sourcehut = callPackage ../applications/version-management/sourcehut { };
 
   sshfs-fuse = callPackage ../tools/filesystems/sshfs-fuse { };
