From: "pseud0n" <pseud0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Added tools/misc/bootloadhid
Date: Thu, 02 Feb 2023 11:58:53 +0000
Message-ID: <214165.patch.b354a2d6318f@nixpkgs.nixlore.dev>
In-Reply-To: <214165@nixpkgs.nixlore.dev>
References: <214165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214165/commits/b354a2d6318f95fd2a9a31c7d36822afef2e3fa5
X-GitHub-Login: pseud0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bootloadhid/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/bootloadhid/default.nix

diff --git a/pkgs/tools/misc/bootloadhid/default.nix b/pkgs/tools/misc/bootloadhid/default.nix
new file mode 100644
index 000000000000..09013946d80c
--- /dev/null
+++ b/pkgs/tools/misc/bootloadhid/default.nix
@@ -0,0 +1,33 @@
+#{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }}:
+{ pkgs, lib, stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "bootloadhid";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pseud0n";
+    repo = "bootloadHID";
+    rev = "32af8b1abe23f3995e94e8eed0c771e59b959d30";
+    sha256 = "17nml7siwk4v134r3cc5sqlg1m4780qy6sr8vz6bh5qgwp6hmj77";
+  };
+
+  #nativeBuildInputs = [ ];
+  buildInputs = with pkgs; [ pkgsCross.avr.buildPackages.gcc libusb-compat-0_1 ];
+
+  buildPhase = ''
+    cd commandline
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    chmod +x bootloadHID
+    cp bootloadHID $out/bin
+  '';
+
+  meta = {
+    description = "A software-only implementation of a low-speed USB device for Atmel’s AVR® microcontrollers";
+    license = lib.licenses.gpl2;
+    maintainers = [  ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6680a09a7c9..ed7b1424de5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1379,6 +1379,8 @@ with pkgs;
 
   asleap = callPackage ../tools/networking/asleap { };
 
+  bootloadHID = callPackage ../tools/misc/bootloadhid { };
+
   butler = callPackage ../games/itch/butler.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
