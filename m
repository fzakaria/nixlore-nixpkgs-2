From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] add tonelib-gfx
Date: Wed, 23 Jun 2021 13:32:16 +0000
Message-ID: <127904.patch.e935ee1078b0@nixpkgs.nixlore.dev>
In-Reply-To: <127904@nixpkgs.nixlore.dev>
References: <127904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127904/commits/e935ee1078b0088e1b174d3a7c92425251ade554
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tonelib-gfx/default.nix             | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/audio/tonelib-gfx/default.nix

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
new file mode 100644
index 000000000000..a85aa02e795b
--- /dev/null
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, dpkg
+, autoPatchelfHook
+, fetchurl
+, gtk3
+, glib
+, desktop-file-utils
+, alsaLib
+, libjack2
+, harfbuzz
+, fribidi
+, pango
+, freetype
+}:
+
+stdenv.mkDerivation
+{
+  name = "tonelib-gfx";
+  src = fetchurl
+    {
+      url = "https://www.tonelib.net/download/ToneLib-GFX-amd64.deb";
+      sha256 = "sha256-wdX3SQSr0IZHsTUl+1Y0iETme3gTyryexhZ/9XHkGeo=";
+    };
+  unpackPhase = "true";
+  buildInputs =
+    [
+      dpkg
+      gtk3
+      glib
+      desktop-file-utils
+      alsaLib
+      libjack2
+      harfbuzz
+      fribidi
+      pango
+      freetype
+    ];
+  nativeBuildInputs =
+    [
+      autoPatchelfHook
+    ];
+  installPhase =
+    ''
+      mkdir -p $out/
+      dpkg -x $src $out 
+      cp $out/usr/* $out/ -r
+      mv $out/bin/ToneLib-GFX $out/bin/tonelib-gfx
+      rm $out/usr/ -r
+    '';
+  meta = with lib; {
+    description = "Tonelib GFX is an amp and effects modeling software for electric guitar and bass.";
+    homepage = "https://tonelib.net/";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45baaaa3099f..7607f9b76ccb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27112,6 +27112,8 @@ in
 
   tortoisehg = callPackage ../applications/version-management/tortoisehg { };
 
+  tonelib-gfx = callPackage ../applications/audio/tonelib-gfx { };
+
   tony = libsForQt514.callPackage ../applications/audio/tony { };
 
   toot = callPackage ../applications/misc/toot { };
