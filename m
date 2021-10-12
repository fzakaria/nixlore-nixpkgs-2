From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] connect-tunnel: init at 12.41.01005 (broken)
Date: Tue, 12 Oct 2021 15:13:31 +0000
Message-ID: <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
In-Reply-To: <141373@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373/commits/491cd54872076aa3ec95ffac0dd36e16aefc6f94
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/connect-tunnel/default.nix     | 92 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/applications/networking/connect-tunnel/default.nix

diff --git a/pkgs/applications/networking/connect-tunnel/default.nix b/pkgs/applications/networking/connect-tunnel/default.nix
new file mode 100644
index 000000000000..82741887ee40
--- /dev/null
+++ b/pkgs/applications/networking/connect-tunnel/default.nix
@@ -0,0 +1,92 @@
+{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems, jre }:
+let
+  altVersion = "12.4.1";
+in
+stdenv.mkDerivation rec {
+  pname = "connect-tunnel";
+  version = "12.41.01005";
+
+  src = {
+    x86_64-linux = fetchurl {
+      url = "https://software.sonicwall.com/CT-NX-VPN%20Clients/CT-${altVersion}/ConnectTunnel_Linux64-${version}.tar";
+      sha256 = "3bf7c1cd7cc594ace2475a02454d2ab9926ffaf84fecc846ba6355c94c7a4e42";
+    };
+    i686-linux = fetchurl {
+      url = "https://software.sonicwall.com/CT-NX-VPN%20Clients/CT-${altVersion}/ConnectTunnel_Linux-{version}.tar";
+      sha256 = "2d0aa727b7cb141afb44b8c4470525287709d063b9dd0667ef8f85e92c983796";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper copyDesktopItems ];
+  buildInputs = [ stdenv.cc.cc.lib ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar -xf $src
+    # Name is different between 32/64 bit
+    ls ConnectTunnel*.tar.bz2 | xargs tar -xf
+    tar xf "usr/local/Aventail/certs.tar.bz2"
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 644 version $out/local/Aventail/version
+    install -Dm 644 cert.pem $out/local/Aventail/cert.pem
+    cd usr/local/Aventail
+
+    install -Dm 644 man/ct.5 $out/local/Aventail/man/ct.5
+    install -Dm 644 nui/nui.jar $out/local/Aventail/nui/nui.jar
+    install -Dm 755 AvConnect $out/local/Aventail/AvConnect # With the normal installer should be 4755
+
+    find help -type f -exec install -Dm 644 "{}" "$out/local/Aventail/{}" \; # Copy help directory
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # install icon
+    install -Dm644 logo.png $out/share/icons/hicolor/128x128/apps/connect-tunnel.png
+  '';
+
+  preFixup = ''
+    makeWrapper ${jre}/bin/java $out/bin/startct \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --add-flags "-jar "$out/local/Aventail/nui/nui.jar""
+    makeWrapper ${jre}/bin/java $out/bin/startctui \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --add-flags "-jar "$out/local/Aventail/nui/nui.jar" --mode gui" # Todo: support debug and scale args
+  '';
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      exec = "startctui";
+      genericName = "SonicWall VPN Connection";
+      icon = "connect-tunnel";
+      name = "Connect Tunnel";
+      desktopName = "Connect Tunnel";
+      startupNotify = false;
+      terminal = false;
+      type = "Application";
+      categories = "GNOME;GTK;Network";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Provides an “in-office” experience for a remote working world with full access away from the office";
+    homepage = "https://www.sonicwall.com/products/remote-access/vpn-clients/";
+    maintainers = with maintainers; [ martfont ];
+    license = {
+      fullName = "SonicWall General Product Agreement";
+      url = "https://www.sonicwall.com/legal/general-product-agreement";
+      free = false;
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20960558ccec..733941839609 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1519,6 +1519,8 @@ with pkgs;
 
   codespell = with python3Packages; toPythonApplication codespell;
 
+  connect-tunnel = callPackage ../applications/networking/connect-tunnel { };
+
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader {};
 
   corsair = with python3Packages; toPythonApplication corsair-scan;
