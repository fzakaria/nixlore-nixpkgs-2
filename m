From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update regarding feedback, cleanup
Date: Mon, 19 Jul 2021 18:38:48 +0000
Message-ID: <130652.patch.4b6bc02005fe@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652/commits/4b6bc02005fe9199af180c9d449d7f4cd553a5db
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/1password-gui.nix      | 18 -----
 .../misc/1password-gui/default-electron.nix   | 67 -------------------
 .../misc/1password-gui/default.nix            | 11 ++-
 3 files changed, 4 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/misc/1password-gui/default-electron.nix

diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
index 1d62cf775c04..1a859f8076b4 100644
--- a/nixos/modules/programs/1password-gui.nix
+++ b/nixos/modules/programs/1password-gui.nix
@@ -27,28 +27,10 @@ in
       polkit.enable = true;
 
       wrappers = {
-        /*_1password-chrome-sandbox = {
-          source = "${pkgs._1password-gui.out}/share/1password/chrome-sandbox";
-          permissions = "u+rwx,g+rx,o-rx";
-        };*/
-
         _1password-keyring-helper = {
-          # source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper";
           source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper-Real";
           owner = "root";
           group = "onepassword";
-          # permissions = "u+rxs,g+rxs,o+rx";
-          # capabilities = "cap_setpcap+ep";
-          setuid = true;
-        };
-
-        _1password-browser-support = {
-          # source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport";
-          source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport-Real";
-          owner = "root";
-          group = "onepassword";
-          # permissions = "u+rxs,g+rxs,o+rx";
-          # capabilities = "cap_setpcap+ep";
           setuid = true;
         };
       };
diff --git a/pkgs/applications/misc/1password-gui/default-electron.nix b/pkgs/applications/misc/1password-gui/default-electron.nix
deleted file mode 100644
index 7da5b5f303da..000000000000
--- a/pkgs/applications/misc/1password-gui/default-electron.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, appimageTools
-, makeWrapper
-, electron_13
-, libudev
-, polkit
-, xorg
-}:
-
-let
-  electron = electron_13;
-in
-stdenv.mkDerivation rec {
-  pname = "1password";
-  version = "8.1.2-2.BETA";
-
-  src = fetchurl {
-    url = "https://downloads.1password.com/linux/tar/beta/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "10rj2qahdqq76jm09cvw7g1bzrrh5pdy446yz2p0pf5n9hha8hp6";
-  };
-
-  buildInputs = [ polkit.bin ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontBuild = true;
-  dontConfigure = true;
-  dontPatchELF = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/${pname} $out/share/applications
-
-    cp -a {1Password-BrowserSupport,1Password-KeyringHelper} $out/bin
-    cp -a {locales,resources} $out/share/${pname}
-    cp -a resources/${pname}.desktop $out/share/applications
-    cp -a resources/icons $out/share
-
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
-
-    patchelf \
-       --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-       --set-rpath ${lib.makeLibraryPath [stdenv.cc.cc.lib]}:$out/share/${pname} \
-       $out/bin/{1Password-BrowserSupport,1Password-KeyringHelper}
-
-    install -D -m0644 com.1password.1Password.policy \
-      $out/share/polkit-1/actions/com.1password.1Password.policy
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --add-flags $out/share/${pname}/resources/app.asar \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc libudev xorg.libXtst ]}"
-  '';
-
-  meta = with lib; {
-    description = "Multi-platform password manager";
-    homepage = "https://1password.com/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ danieldk timstott savannidgerinel sebtm ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index b248b40b8249..5c9bc5a03210 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -30,16 +30,16 @@
 , systemd
 , udev
 , xdg-utils
-, libudev
+, udev
 , xorg
 }:
 stdenv.mkDerivation rec {
   pname = "1password";
-  version = "8.1.2-10.BETA";
+  version = "8.1.2-82.BETA";
 
   src = fetchurl {
     url = "https://downloads.1password.com/linux/tar/beta/x86_64/1password-${version}.x64.tar.gz";
-    sha256 = "0241kxvwyq2j273msqqcf45lc2d2r6njjng5aq554vxsfrw569b7";
+    sha256 = "1rk8zz7c7659r8wdb8a6zj7wwr1mr6nyfhr35g4ysamw87mfprss";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -111,9 +111,6 @@ stdenv.mkDerivation rec {
       mv $out/share/1password/1Password-KeyringHelper $out/share/1password/1Password-KeyringHelper-Real
       ln -sf /run/wrappers/bin/_1password-keyring-helper $out/share/1password/1Password-KeyringHelper
 
-      mv $out/share/1password/1Password-BrowserSupport $out/share/1password/1Password-BrowserSupport-Real
-      ln -sf /run/wrappers/bin/_1password-browser-support $out/share/1password/1Password-BrowserSupport
-
       install -D -m0644 com.1password.1Password.policy \
         $out/share/polkit-1/actions/com.1password.1Password.policy
 
@@ -129,4 +126,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ timstott savannidgerinel ];
     platforms = [ "x86_64-linux" ];
   };
-}
\ No newline at end of file
+}
