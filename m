From: "Zaripov Kamil" <zaripov-kamil@yandex-team.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stlink: fix stlink build for macos
Date: Sun, 08 May 2022 16:25:27 +0000
Message-ID: <172073.patch.49dce7182fe5@nixpkgs.nixlore.dev>
In-Reply-To: <172073@nixpkgs.nixlore.dev>
References: <172073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172073/commits/49dce7182fe550d190b73ede64295c486c1b6763
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently stlink build fails on macOS since version 1.7.0 didn't contain
https://github.com/stlink-org/stlink/commit/468b1d2daa853b975c33ab69876c486734f2c6a7
commit from upstream. This commit adds dependency on Security framework
required for libusb.
---
 pkgs/development/tools/misc/stlink/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
index 2fbb60a0ddcc..850d0ea21bf8 100644
--- a/pkgs/development/tools/misc/stlink/default.nix
+++ b/pkgs/development/tools/misc/stlink/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , libusb1
 , gtk3
@@ -27,6 +28,13 @@ in stdenv.mkDerivation rec {
     sha256 = "03xypffpbp4imrczbxmq69vgkr7mbp0ps9dk815br5wwlz6vgygl";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/stlink-org/stlink/commit/468b1d2daa853b975c33ab69876c486734f2c6a7.diff";
+      sha256 = "sha256-ueSi/zc7xbOATl0yBtCL4U64IQ/yqu6sMYDOiPl1JBI=";
+    })
+  ];
+
   buildInputs = [
     libusb1'
   ] ++ lib.optionals withGUI [
