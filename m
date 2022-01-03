From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] vtune: init at 2022.1.0-98
Date: Mon, 03 Jan 2022 23:30:35 +0000
Message-ID: <153411.patch.a1b5d4cebc21@nixpkgs.nixlore.dev>
In-Reply-To: <153411@nixpkgs.nixlore.dev>
References: <153411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153411/commits/a1b5d4cebc21e91aa5f3cc7439f875746aca1609
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/profiling/vtune/default.nix         | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/tools/profiling/vtune/default.nix

diff --git a/pkgs/development/tools/profiling/vtune/default.nix b/pkgs/development/tools/profiling/vtune/default.nix
new file mode 100644
index 000000000000..2665fb6b9fa0
--- /dev/null
+++ b/pkgs/development/tools/profiling/vtune/default.nix
@@ -0,0 +1,116 @@
+{ stdenv, lib, fetchurl, autoPatchelfHook, wrapGAppsHook
+, libarchive
+
+, hwloc
+, libndctl
+, gdbm
+, ncurses5
+, readline
+, fontconfig
+, libxkbcommon
+, openssl
+, libkrb5
+, gtk3
+, glib
+, gdk-pixbuf
+, cairo
+, pango
+, icu67
+, atk
+, nss
+, cups
+, alsa-lib
+, mesa
+, libglvnd
+, kmod
+, systemdMinimal
+, xorg
+}:
+
+let
+  version = "2022.1.0-98";
+  baseVersion = lib.head (lib.splitString "-" version);
+
+  # See the build output for a list of components and their versions
+  components = [
+    { id = "intel.oneapi.lin.oneapi-common.licensing"; version = "2022.0.0-59"; }
+    { id = "intel.oneapi.lin.vtune"; version = "2022.1.0-98"; }
+  ];
+in stdenv.mkDerivation {
+  pname = "vtune";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://registrationcenter-download.intel.com/akdlm/irc_nas/18447/l_oneapi_vtune_p_2022.1.0.98_offline.sh";
+    sha256 = "sha256-Ox0MYhUNhYXegTRMeCk6keXfG49XsdgPXoSkq/yNQ4I=";
+  };
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+
+    hwloc
+    libndctl
+    gdbm
+    ncurses5
+    readline
+    fontconfig
+    libxkbcommon
+    openssl
+    libkrb5
+    gtk3
+    glib
+    gdk-pixbuf
+    cairo
+    pango
+    icu67
+    atk
+    nss
+    cups
+    alsa-lib
+    mesa
+    libglvnd
+    kmod
+    systemdMinimal
+  ] ++ (with xorg; [
+    libXrandr
+    libxcb
+    libxshmfence
+    xcbutilimage
+    xcbutilkeysyms
+    xcbutilrenderutil
+    xcbutilwm
+  ]);
+
+  autoPatchelfIgnoreMissingDeps = true;
+
+  nativeBuildInputs = [
+    libarchive autoPatchelfHook
+  ];
+
+  unpackPhase = ''
+    bash $src -x
+    cd l_oneapi_*
+
+    >&2 echo "All components in the archive:"
+    >&2 find packages -type d -maxdepth 1
+  '';
+
+  installPhase = let
+    commands = map (component: "bsdtar xf packages/${component.id},v=${component.version}/cupPayload.cup --strip-components=1 -C $out/opt/intel") components;
+  in ''
+    mkdir -p $out/opt/intel $out/bin
+
+    ${builtins.concatStringsSep "\n" commands}
+
+    for executable in "vtune" "vtune-gui" "vtune-agent" "vtune-backend" "vtune-worker"; do
+      ln -s $out/opt/intel/vtune/${baseVersion}/bin64/$executable $out/bin/$executable
+    done
+  '';
+
+  meta = with lib; {
+    description = "Performance analysis tool for x86-based machines";
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ zhaofengli ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90c38df0f978..506e30a4caaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10607,6 +10607,8 @@ with pkgs;
     SDL = SDL_sixel;
   };
 
+  vtune = callPackage ../development/tools/profiling/vtune { };
+
   openconnect = openconnect_gnutls;
 
   openconnect_openssl = callPackage ../tools/networking/openconnect {
