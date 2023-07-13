From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineflash: init at 0.5.4
Date: Thu, 13 Jul 2023 18:05:34 +0000
Message-ID: <243312.patch.5ad3090adc4e@nixpkgs.nixlore.dev>
In-Reply-To: <243312@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312/commits/5ad3090adc4e4c5bb75af83267af6dab54bfd942
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pineflash/package.nix | 94 +++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/pi/pineflash/package.nix

diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
new file mode 100644
index 000000000000..0395bda3896b
--- /dev/null
+++ b/pkgs/by-name/pi/pineflash/package.nix
@@ -0,0 +1,94 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, makeDesktopItem
+, copyDesktopItems
+, atk
+, blisp
+, bzip2
+, cairo
+, dfu-util
+, gdk-pixbuf
+, glib
+, gtk3
+, libusb1
+, libxkbcommon
+, openssl
+, pango
+, udev
+, stdenv
+, darwin
+, wayland
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pineflash";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "Spagett1";
+    repo = "PineFlash";
+    rev = version;
+    hash = "sha256-4izfxApaCLbetZmMMKZIAknb+88B7z2WO+sBafehKHI=";
+    fetchSubmodules = true;
+  };
+
+  desktopItems = [(makeDesktopItem {
+    name = pname;
+    exec = "pineflash";
+    desktopName = "PineFlash";
+    comment = meta.description;
+    categories = [ "Utility" ];
+  })];
+
+  cargoHash = "sha256-VtUq/scRnx52ibqvUIqvaloaQpZyyXUlJYd2UIKQTjg=";
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    atk
+    bzip2
+    blisp
+    cairo
+    dfu-util
+    gdk-pixbuf
+    glib
+    gtk3
+    libusb1
+    libxkbcommon
+    openssl
+    pango
+    udev
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.CoreGraphics
+    darwin.apple_sdk.frameworks.Foundation
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ] ++ lib.optionals stdenv.isLinux [
+    wayland
+  ];
+
+  postPatch = ''
+    # Linux
+    substituteInPlace src/submodules/flash.rs \
+      --replace 'dfupath = "dfu-util";' 'dfupath = "${dfu-util}/bin/dfu-util";' \
+      --replace 'blisppath = "blisp";' 'blisppath = "${blisp}/bin/blisp";'
+    # Darwin
+    substituteInPlace src/submodules/flash.rs \
+        --replace 'Command::new("dfu-util")' 'Command::new("${dfu-util}/bin/dfu-util")' \
+        --replace 'Command::new("blisp")' 'Command::new("${blisp}/bin/blisp")'
+  '';
+
+  meta = with lib; {
+    description = "A tool to flash ironos to the pinecil soldering iron and possibly other pine64 devices in the future";
+    homepage = "https://github.com/Spagett1/PineFlash";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ janik ];
+  };
+}
