From: "Lyle Mantooth" <lyle.mantooth@primasupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lbry: init at 0.48.2
Date: Wed, 26 Aug 2020 12:48:14 +0000
Message-ID: <96368.patch.83ad263f8092@nixpkgs.nixlore.dev>
In-Reply-To: <96368@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368/commits/83ad263f809222634e831d07c59b3e6745fd971e
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/lbry/default.nix | 85 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/applications/video/lbry/default.nix

diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
new file mode 100644
index 000000000000..94c7176ef2eb
--- /dev/null
+++ b/pkgs/applications/video/lbry/default.nix
@@ -0,0 +1,85 @@
+{ stdenv
+, dpkg
+, fetchurl
+, at-spi2-core
+, atomEnv
+, ffmpeg
+, gtk3
+, libdrm
+, libpulseaudio
+, libuuid
+, makeWrapper
+, mesa
+, xdg_utils
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lbry-desktop";
+  version = "0.48.2";
+
+  src = fetchurl {
+    url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.deb";
+    sha256 = "0kqyiv9lfck9zzhiqpbvmlbyk09hajcaa2bpk1i3w03yk548an6z";
+  };
+
+  rpath = stdenv.lib.makeLibraryPath [
+    at-spi2-core
+    libdrm
+    libpulseaudio
+    libuuid
+    mesa
+    xorg.libXScrnSaver
+    xorg.libxcb
+  ] + ":${atomEnv.libPath}";
+
+  buildInputs = [
+    ffmpeg
+    gtk3
+  ];
+
+  nativeBuildInputs = [ dpkg makeWrapper ];
+
+  dontBuild = true;
+  dontPatchELF = true;
+
+  unpackPhase = ''
+      dpkg --fsys-tarfile $src | tar --extract
+      rm -rf usr/share/lintian
+  '';
+
+  installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      mv usr/* $out
+      mv opt/LBRY $out/
+
+      # Otherwise it looks "suspicious"
+      chmod -R g-w $out
+
+      for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
+        patchelf --set-rpath ${rpath}:$out/LBRY $file || true
+      done
+
+      makeWrapper $out/LBRY/lbry $out/bin/lbry \
+        --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
+        --prefix PATH : ${ffmpeg}/bin:${xdg_utils}/bin
+
+      # Fix the desktop link
+      substituteInPlace $out/share/applications/lbry.desktop \
+        --replace /opt/LBRY/ $out/bin/
+
+      runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    changelog = "https://github.com/lbryio/lbry-desktop/blob/master/CHANGELOG.md";
+    description = "Official LBRY.tv desktop client";
+    downloadPage = "https://lbry.com/get";
+    homepage = "https://lbry.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ islandusurper ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6984ee0a757b..9e9e8e3676bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22140,6 +22140,8 @@ in
 
   lbdb = callPackage ../tools/misc/lbdb { abook = null; gnupg = null; goobook = null; khard = null; mu = null; };
 
+  lbry = callPackage ../applications/video/lbry { };
+
   lbzip2 = callPackage ../tools/compression/lbzip2 { };
 
   lci = callPackage ../applications/science/logic/lci {};
