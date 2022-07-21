From: "Daniel Jour" <musteresel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: add version 11.2
Date: Thu, 21 Jul 2022 10:01:31 +0000
Message-ID: <182325.patch.7842d4d1e3d9@nixpkgs.nixlore.dev>
In-Reply-To: <182325@nixpkgs.nixlore.dev>
References: <182325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182325/commits/7842d4d1e3d951e23a52bd98c1f99ce4eb68c832
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer GCC version for arm embedded development
---
 .../compilers/gcc-arm-embedded/11/default.nix | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc-arm-embedded/11/default.nix

diff --git a/pkgs/development/compilers/gcc-arm-embedded/11/default.nix b/pkgs/development/compilers/gcc-arm-embedded/11/default.nix
new file mode 100644
index 000000000000..edbb0bc71675
--- /dev/null
+++ b/pkgs/development/compilers/gcc-arm-embedded/11/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses5
+, python27
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gcc-arm-embedded";
+  version = "11.2";
+  release = "11.2-2022.02";
+
+  suffix = {
+    aarch64-linux = "aarch64";
+    x86_64-linux  = "x86_64";
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://developer.arm.com/-/media/Files/downloads/gnu/${release}/binrel/gcc-arm-${release}-${suffix}-arm-none-eabi.tar.xz";
+    sha256 = {
+      aarch64-linux = "0pzmmdy49xgnnp17jbw76bxfwpdrnn2m976lgv5hhfafi7jq47gg";
+      x86_64-linux  = "09h3qqr7abjszvnrdcff1chrydipq90njmdh8l111h37wmdcsnlc";
+    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r * $out
+    ln -s $out/share/doc/gcc-arm-none-eabi/man $out/man
+  '';
+
+  preFixup = ''
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+      patchelf --set-rpath ${lib.makeLibraryPath [ "$out" stdenv.cc.cc ncurses5 python27 ]} "$f" || true
+    done
+  '';
+
+  meta = with lib; {
+    license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
