From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsar: init at 1.103.0
Date: Sun, 19 Mar 2023 08:38:00 +0000
Message-ID: <221979.patch.4966e30cbafb@nixpkgs.nixlore.dev>
In-Reply-To: <221979@nixpkgs.nixlore.dev>
References: <221979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221979/commits/4966e30cbafbb2fd99c8301caf4dea5d90dea6c6
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulsar is Community-led Hyper-Hackable Text Editor,
Forked from Atom
---
 pkgs/applications/editors/pulsar/default.nix | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/editors/pulsar/default.nix

diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
new file mode 100644
index 000000000000..95cdc72b0ee9
--- /dev/null
+++ b/pkgs/applications/editors/pulsar/default.nix
@@ -0,0 +1,62 @@
+{ fetchurl, autoPatchelfHook, dpkg, makeWrapper, wrapGAppsHook, xdg-utils
+, stdenv, lib, zlib, glib, alsa-lib, dbus, gtk3, atk, pango, freetype, fontconfig
+, gdk-pixbuf, cairo, cups, expat, libgpg-error, nspr
+, nss, xorg, libcap, systemd, libnotify, libsecret, libuuid, at-spi2-atk
+, at-spi2-core, libdbusmenu, libdrm, mesa, imagemagick, openssl_1_1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pulsar";
+  version = "1.103.0";
+
+  src = fetchurl {
+    url = "https://github.com/pulsar-edit/pulsar/releases/download/v${version}/Linux.pulsar_${version}_amd64.deb";
+    sha256 = "sha256-PZF+JaeAqsn/kxgQwyEn4Igm7GUsc+ie2FBXwHOSY5o=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper wrapGAppsHook ];
+
+  buildInputs = [
+    stdenv.cc.cc zlib glib dbus gtk3 atk pango freetype
+    fontconfig gdk-pixbuf cairo cups expat libgpg-error alsa-lib nspr nss
+    xorg.libXrender xorg.libX11 xorg.libXext xorg.libXdamage xorg.libXtst
+    xorg.libXcomposite xorg.libXi xorg.libXfixes xorg.libXrandr
+    xorg.libXcursor xorg.libxkbfile xorg.libXScrnSaver xorg.libxshmfence
+    libcap systemd libnotify
+    xorg.libxcb libsecret libuuid at-spi2-atk at-spi2-core libdbusmenu
+    libdrm gtk3 mesa imagemagick openssl_1_1
+  ];
+
+  runtimeDependencies =
+    [ (lib.getLib systemd) libnotify libdbusmenu xdg-utils ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp -R "opt" "$out"
+    cp -R "usr/share" "$out/share"
+    # chmod -R g-w "$out"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper $out/opt/Pulsar/pulsar $out/bin/pulsar \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
+      "''${gappsWrapperArgs[@]}"
+    substituteInPlace $out/share/applications/pulsar.desktop \
+      --replace "/opt/Pulsar/pulsar" "pulsar"
+  '';
+
+  meta = with lib; {
+    description = "A Community-led Hyper-Hackable Text Editor, Forked from Atom, built on Electron";
+    homepage = "https://github.com/pulsar-edit/pulsar";
+    changelog = "https://github.com/pulsar-edit/pulsar/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ anpin ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ac2d1d0abdd..53dce33482e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39541,4 +39541,6 @@ with pkgs;
   udict = callPackage ../applications/misc/udict { };
 
   duden = callPackage ../applications/misc/duden { };
+
+  pulsar = callPackage ../applications/editors/pulsar {};
 }
