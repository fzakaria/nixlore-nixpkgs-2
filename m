From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upower: Fix GI_TYPELIB_PATH for tests
Date: Sun, 24 Jul 2022 11:29:53 +0000
Message-ID: <182687.patch.9b0f3bcc820b@nixpkgs.nixlore.dev>
In-Reply-To: <182687@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687/commits/9b0f3bcc820b12ced9149aadd11190466d057f1c
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection doesn't handle checkInputs since
https://github.com/NixOS/nixpkgs/pull/177538, so tests
couldn't find UMockdev namespace. Added umockdev to buildInputs.
---
 pkgs/os-specific/linux/upower/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index 279f7c22e646..ae24c4db6ec8 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
     libusb1
     udev
     systemd
+    # Duplicate from checkInputs until https://github.com/NixOS/nixpkgs/issues/161570 is solved
+    umockdev
   ] ++ lib.optionals useIMobileDevice [
     libimobiledevice
   ];
