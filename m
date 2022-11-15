From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-aarch64-embedded: init at 11.3.rel1
Date: Tue, 15 Nov 2022 04:20:54 +0000
Message-ID: <201278.patch.963385db5291@nixpkgs.nixlore.dev>
In-Reply-To: <201278@nixpkgs.nixlore.dev>
References: <201278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201278/commits/963385db529154ab193334f58b2c48471bb19b47
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gcc-aarch64-embedded/11/default.nix       | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc-aarch64-embedded/11/default.nix

diff --git a/pkgs/development/compilers/gcc-aarch64-embedded/11/default.nix b/pkgs/development/compilers/gcc-aarch64-embedded/11/default.nix
new file mode 100644
index 000000000000..368ac53d74e2
--- /dev/null
+++ b/pkgs/development/compilers/gcc-aarch64-embedded/11/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses5
+, python38
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gcc-aarch64-embedded";
+  version = "11.3.rel1";
+
+  platform = {
+    aarch64-linux = "aarch64";
+    x86_64-darwin = "darwin-x86_64";
+    x86_64-linux  = "x86_64";
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://developer.arm.com/-/media/Files/downloads/gnu/${version}/binrel/arm-gnu-toolchain-${version}-${platform}-aarch64-none-elf.tar.xz";
+    hash = {
+      aarch64-linux = "sha256-xe09gSOhr9Z99Zt95SC5GgruzXW3CLp1fHBvy0gj6Fo=";
+      x86_64-darwin = "sha256-y47lDfHVQTXcDleheH7ajAkPpVYaqiD8vMBUjfuNzrI=";
+      x86_64-linux  = "sha256-+55WKpDeGzopYblSGTwcZSCHKqFILApeCreZcOxudpA=";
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
+  '';
+
+  preFixup = ''
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+      patchelf --set-rpath ${lib.makeLibraryPath [ "$out" stdenv.cc.cc ncurses5 python38 ]} "$f" || true
+    done
+  '';
+
+  meta = with lib; {
+    description = "Pre-built GNU toolchain from aarch64 Cortex-A & Cortex-R processors";
+    homepage = "https://developer.arm.com/open-source/gnu-toolchain/gnu-rm";
+    license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
+    maintainers = with maintainers; [ newam ];
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33dc02ea20ce..430c49a42c08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15212,6 +15212,9 @@ with pkgs;
 
   gcl_2_6_13_pre = callPackage ../development/compilers/gcl/2.6.13-pre.nix { };
 
+  gcc-aarch64-embedded-11 = callPackage ../development/compilers/gcc-aarch64-embedded/11 { };
+  gcc-aarch64-embedded = gcc-aarch64-embedded-11;
+
   gcc-arm-embedded-6 = callPackage ../development/compilers/gcc-arm-embedded/6 { };
   gcc-arm-embedded-7 = callPackage ../development/compilers/gcc-arm-embedded/7 { };
   gcc-arm-embedded-8 = callPackage ../development/compilers/gcc-arm-embedded/8 { };
