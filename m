From: "Ilya Kharin" <akscram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openocd: libgpiod is supported only by linux
Date: Fri, 29 Oct 2021 12:53:25 +0000
Message-ID: <143652.patch.098c657af8a1@nixpkgs.nixlore.dev>
In-Reply-To: <143652@nixpkgs.nixlore.dev>
References: <143652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143652/commits/098c657af8a1dc862a87ac62e63dcd335c98639d
X-GitHub-Login: akscram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/openocd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/openocd/default.nix b/pkgs/development/embedded/openocd/default.nix
index f61c0cbe5175..0bb5bcee2808 100644
--- a/pkgs/development/embedded/openocd/default.nix
+++ b/pkgs/development/embedded/openocd/default.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ hidapi libftdi1 libusb1 libgpiod ];
+  buildInputs = [ hidapi libftdi1 libusb1 ]
+    ++ lib.optionals stdenv.isLinux [ libgpiod ];
 
   configureFlags = [
     "--enable-jtag_vpi"
