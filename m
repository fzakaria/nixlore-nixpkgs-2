From: "Krysztal" <suibing112233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux-qq: init at 3.0.0-571
Date: Wed, 25 Jan 2023 10:32:58 +0000
Message-ID: <212574.patch.3b7663293c8d@nixpkgs.nixlore.dev>
In-Reply-To: <212574@nixpkgs.nixlore.dev>
References: <212574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212574/commits/3b7663293c8df22277cc131f701740fd9a87a7b1
X-GitHub-Login: Krysztal112233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  9 ++
 .../networking/linux-qq/default.nix           | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/applications/networking/linux-qq/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 61096b5981ce..e2e43c64d78a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16381,5 +16381,14 @@
     email = "me@samuelrounce.co.uk";
     github = "srounce";
     githubId = 60792;
+  };  
+  krysztal = {
+    name = "Krysztal";
+    email = "suibing112233@outlook.com";
+    github = "SUIBING112233";
+    githubId = 20512501;
+    keys = [{
+      fingerprint = "B201 D0C9 6041 4E5E B6BF  5B14 3882 0F4C 51AF 4A5F";
+    }];
   };
 }
diff --git a/pkgs/applications/networking/linux-qq/default.nix b/pkgs/applications/networking/linux-qq/default.nix
new file mode 100644
index 000000000000..6dcedd811467
--- /dev/null
+++ b/pkgs/applications/networking/linux-qq/default.nix
@@ -0,0 +1,90 @@
+{ pkgs
+, lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, ...
+}:
+with lib;
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  plat = {
+    x86_64-linux = "amd64";
+    aarch64-linux = "arm64";
+  }.${system} or throwSystem;
+
+  sha256 = {
+    x86_64-linux = "f0a714859c20785cc6cab4084d69c953310f1993828f42c81cb991b8aaa48264";
+    aarch64-linux = "2ef13e3ebcaae0a2eef8115856b1a24f005d80eac182e3c741def730c1657e26";
+  }.${system} or throwSystem;
+in
+stdenv.mkDerivation rec {
+  version = "3.0.0-571";
+  pname = "linux-qq";
+
+  src = fetchurl {
+    name = "linuxqq_${version}_${plat}.deb";
+    url = "https://dldir1.qq.com/qqfile/qq/QQNT/c005c911/linuxqq_${version}_${plat}.deb";
+    inherit sha256;
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg ];
+
+  buildInputs = with pkgs;[
+    alsa-lib
+    at-spi2-atk
+    cups.lib
+    dbus.lib
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libdrm
+    libxkbcommon
+    mesa
+    nspr
+    nss
+    pango
+    libgcrypt
+    libkrb5
+  ] ++ (with pkgs.xorg; [
+    libX11
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXrandr
+    libxcb
+    libxshmfence
+  ]);
+
+  runtimeDependencies = with pkgs; [ eudev ];
+
+  unpackCmd = "dpkg -x $src .";
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib && cp -r opt/QQ/* $_
+    mkdir -p $out/bin && ln -s $out/lib/qq $_/qq
+    cp -r usr/* $out
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/share/applications/qq.desktop \
+          --replace "Exec=/opt/QQ/qq" "Exec=$out/bin/QQ/qq"
+  '';
+
+  meta = {
+    description = "The official QQ client for linux";
+    homepage = "https://im.qq.com";
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ krysztal ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afab231cfb9b..86cfa0549232 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38705,4 +38705,6 @@ with pkgs;
   resgate = callPackage ../servers/resgate { };
 
   oversteer = callPackage ../applications/misc/oversteer { };
+
+  linux-qq = callPackage ../applications/networking/linux-qq { };
 }
