From: "loucass003" <loucass003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chataigne: init at 1.8.0
Date: Wed, 28 Jul 2021 20:22:39 +0000
Message-ID: <131872.patch.c8c72c535d10@nixpkgs.nixlore.dev>
In-Reply-To: <131872@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872/commits/c8c72c535d10b154e8570ffdb67df6b6a1ee9bb7
X-GitHub-Login: loucass003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/chataigne/default.nix | 34 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/chataigne/default.nix

diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
new file mode 100644
index 000000000000..43d0ba0493de
--- /dev/null
+++ b/pkgs/applications/misc/chataigne/default.nix
@@ -0,0 +1,34 @@
+{ lib, fetchurl, appimageTools, pkgs }:
+
+let
+  pname = "chataigne";
+  version = "1.8.0";
+  name = "${pname}-${version}";
+  src = fetchurl {
+    url = "https://benjamin.kuperberg.fr/chataigne/user/data/Chataigne-linux-x64-1.8.0.AppImage";
+    name="${pname}-${version}.AppImage";
+    sha512 = "aHo+8U0jRczJHQwMMmvNYpWdamensO5hpIIHgaayvvI+NFoN4Hb9VhVY9vJgv5OkzktjhfTs4WsB+SHUDjQF2Q==";
+  };
+  curlWithGnutls = pkgs.curl.override { gnutlsSupport = true; sslSupport = false; };
+in
+appimageTools.wrapType2 {
+  inherit name src;
+
+  extraPkgs = pkgs: with pkgs; [
+    bluez avahi curlWithGnutls libjack2 gtk3 SDL2 fuse libusb1 hidapi
+    xorg.libX11 xorg.libXinerama xorg.xrandr xorg.libXcursor xorg.libXcomposite
+    mesa alsaLib
+  ];
+
+  extraInstallCommands = ''
+    mv $out/bin/{${name},${pname}}
+  '';
+
+  meta = with lib; {
+    description = "Artist-friendly Modular Machine for Art and Technology";
+    homepage = "https://benjamin.kuperberg.fr/chataigne";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ llelievr ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a13a4706685..167b2bf30d5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1289,6 +1289,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  chataigne = callPackage ../applications/misc/chataigne { };
+
   ec2_api_tools = callPackage ../tools/virtualization/ec2-api-tools { };
 
   ec2_ami_tools = callPackage ../tools/virtualization/ec2-ami-tools { };
