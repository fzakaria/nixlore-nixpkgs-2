From: "Fritz Mahnke" <fritz@mahnke.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualxt: init at 0.9
Date: Sun, 03 Sep 2023 19:08:41 +0000
Message-ID: <253167.patch.e83346336570@nixpkgs.nixlore.dev>
In-Reply-To: <253167@nixpkgs.nixlore.dev>
References: <253167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253167/commits/e8334633657034847262d889b326d8ba39c8d4d7
X-GitHub-Login: fmahnke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package for VirtualXT emulator
---
 .../emulators/virtualxt/default.nix           | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/emulators/virtualxt/default.nix

diff --git a/pkgs/applications/emulators/virtualxt/default.nix b/pkgs/applications/emulators/virtualxt/default.nix
new file mode 100644
index 0000000000000..b71829f193067
--- /dev/null
+++ b/pkgs/applications/emulators/virtualxt/default.nix
@@ -0,0 +1,63 @@
+{ lib, stdenv, fetchFromGitHub
+, makeWrapper, premake5
+, libpcap
+, SDL2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "virtualxt";
+  version = "0.9";
+
+  src = fetchFromGitHub {
+    owner = "andreas-jonsson";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RFafBwYhBtUILnZ9wSwMd+7jUIGh+yMMXu5SAK7AYHw=";
+  };
+
+  nativeBuildInputs = [ makeWrapper premake5 ];
+  buildInputs = [ SDL2 libpcap ];
+
+  buildFlags = [ "sdl2-frontend modules" ];
+
+  premakeFlags = [ "--modules" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    set -e
+
+    share=$out/share; bin=$out/bin
+    modules=$share/modules
+
+    mkdir -p $share/bios $share/boot $modules $bin
+
+    cp build/bin/* $bin
+    cp boot/* $share/boot
+    cp bios/*.bin bios/*.ROM $share/bios
+    cp modules/*.vxt $modules
+
+    wrapProgram $bin/virtualxt \
+        --run 'XDG_DATA_HOME="''${XDG_DATA_HOME:-$HOME/.local/share}"' \
+        --run 'VXT_DATA="$XDG_DATA_HOME/virtualxt"' \
+        --run 'mkdir -p "$VXT_DATA"' \
+        --run "cp $share/boot/*.img"' "$VXT_DATA"' \
+        --run 'chmod 644 "$VXT_DATA"/*.img' \
+        --set VXT_DEFAULT_MODULES_PATH $modules \
+        --set VXT_DEFAULT_BIOS_PATH $share/bios/GLABIOS.ROM \
+        --set VXT_DEFAULT_VXTX_BIOS_PATH $share/bios/vxtx.bin \
+        --run 'export VXT_DEFAULT_HD_IMAGE="$VXT_DATA/freedos_hd.img"'
+
+    set +e
+
+    runHook postInstall
+  '';
+
+  meta = {
+      homepage = "https://virtualxt.org";
+      description = "A portable, lightweight IBM PC/XT emulator written in C.";
+      license = lib.licenses.zlib;
+      maintainers = with lib.maintainers; [ fmahnke ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df28b7db03e0..381efb00f342c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2762,6 +2762,8 @@ with pkgs;
 
   vice = callPackage ../applications/emulators/vice { };
 
+  virtualxt = callPackage ../applications/emulators/virtualxt { };
+
   winetricks = callPackage ../applications/emulators/wine/winetricks.nix {
     inherit (gnome) zenity;
   };
