From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Stash current changes for consultation
Date: Mon, 19 Jul 2021 18:38:46 +0000
Message-ID: <130652.patch.2fc25a9e99cb@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652/commits/2fc25a9e99cbd227701d8e2eef4c5e1e197461e0
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/1password-gui.nix      | 50 ++++++++++++++
 .../misc/1password-gui/default-electron.nix   | 67 +++++++++++++++++++
 .../misc/1password-gui/default.nix            | 16 +++--
 4 files changed, 130 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/programs/1password-gui.nix
 create mode 100644 pkgs/applications/misc/1password-gui/default-electron.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bff7b83ea711..5c9e73b62d4c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -109,6 +109,7 @@
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/nixops-autoluks.nix
+  ./programs/1password-gui.nix
   ./programs/adb.nix
   ./programs/appgate-sdp.nix
   ./programs/atop.nix
diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
new file mode 100644
index 000000000000..a3d3e46e0b9d
--- /dev/null
+++ b/nixos/modules/programs/1password-gui.nix
@@ -0,0 +1,50 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs._1password-gui;
+
+in
+{
+  options = {
+    programs._1password-gui = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to install 1password-gui with systme-authentication.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs._1password-gui ];
+
+    security = {
+      pam.services.polkit-1.fprintAuth = true;
+      polkit.enable = true;
+
+      wrappers = {
+        /*_1password-chrome-sandbox = {
+          source = "${pkgs._1password-gui.out}/share/1password/chrome-sandbox";
+          permissions = "u+rwx,g+rx,o-rx";
+        };*/
+
+        _1password-keyring-helper = {
+          #source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper";
+          source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper2";
+          owner = "root";
+          group = "onepassword";
+          permissions = "u+rxs,g+rxs,o+rx";
+          capabilities = "cap_setpcap+ep";
+        };
+      };
+    };
+
+    services.gnome.gnome-keyring.enable = true;
+
+    users.groups.onepassword = {};
+  };
+}
diff --git a/pkgs/applications/misc/1password-gui/default-electron.nix b/pkgs/applications/misc/1password-gui/default-electron.nix
new file mode 100644
index 000000000000..7da5b5f303da
--- /dev/null
+++ b/pkgs/applications/misc/1password-gui/default-electron.nix
@@ -0,0 +1,67 @@
+{ lib, stdenv
+, fetchurl
+, appimageTools
+, makeWrapper
+, electron_13
+, libudev
+, polkit
+, xorg
+}:
+
+let
+  electron = electron_13;
+in
+stdenv.mkDerivation rec {
+  pname = "1password";
+  version = "8.1.2-2.BETA";
+
+  src = fetchurl {
+    url = "https://downloads.1password.com/linux/tar/beta/x86_64/1password-${version}.x64.tar.gz";
+    sha256 = "10rj2qahdqq76jm09cvw7g1bzrrh5pdy446yz2p0pf5n9hha8hp6";
+  };
+
+  buildInputs = [ polkit.bin ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/${pname} $out/share/applications
+
+    cp -a {1Password-BrowserSupport,1Password-KeyringHelper} $out/bin
+    cp -a {locales,resources} $out/share/${pname}
+    cp -a resources/${pname}.desktop $out/share/applications
+    cp -a resources/icons $out/share
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
+
+    patchelf \
+       --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+       --set-rpath ${lib.makeLibraryPath [stdenv.cc.cc.lib]}:$out/share/${pname} \
+       $out/bin/{1Password-BrowserSupport,1Password-KeyringHelper}
+
+    install -D -m0644 com.1password.1Password.policy \
+      $out/share/polkit-1/actions/com.1password.1Password.policy
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --add-flags $out/share/${pname}/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc libudev xorg.libXtst ]}"
+  '';
+
+  meta = with lib; {
+    description = "Multi-platform password manager";
+    homepage = "https://1password.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ danieldk timstott savannidgerinel sebtm ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index 486fb6b5f9ce..a2c8176a0491 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -30,14 +30,16 @@
 , systemd
 , udev
 , xdg-utils
+, libudev
+, xorg
 }:
 stdenv.mkDerivation rec {
   pname = "1password";
-  version = "8.1.1";
+  version = "8.1.2-10.BETA";
 
   src = fetchurl {
-    url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy";
+    url = "https://downloads.1password.com/linux/tar/beta/x86_64/1password-${version}.x64.tar.gz";
+    sha256 = "0241kxvwyq2j273msqqcf45lc2d2r6njjng5aq554vxsfrw569b7";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -106,6 +108,12 @@ stdenv.mkDerivation rec {
         --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
 
+      mv $out/share/1password/1Password-KeyringHelper $out/share/1password/1Password-KeyringHelper2
+      ln -sf /run/wrappers/bin/_1password-keyring-helper $out/share/1password/1Password-KeyringHelper
+
+      install -D -m0644 com.1password.1Password.policy \
+        $out/share/polkit-1/actions/com.1password.1Password.policy
+
       runHook postInstall
     '';
 
@@ -118,4 +126,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ timstott savannidgerinel ];
     platforms = [ "x86_64-linux" ];
   };
-}
+}
\ No newline at end of file
