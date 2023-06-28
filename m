From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuxedo-keyboard: 3.2.5 -> unstable-2023-06-19
Date: Wed, 28 Jun 2023 06:19:37 +0000
Message-ID: <240276.patch.d665da13eb81@nixpkgs.nixlore.dev>
In-Reply-To: <240276@nixpkgs.nixlore.dev>
References: <240276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240276/commits/d665da13eb817b26d921308a8b6c876a8d0d1f47
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes changes needed to build on kernel >= 6.4
---
 pkgs/os-specific/linux/tuxedo-keyboard/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
index e6eccaa51d7e..e40587932c8d 100644
--- a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
@@ -2,13 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "tuxedo-keyboard-${kernel.version}";
-  version = "3.2.5";
+  version = "unstable-2023-06-19";
+  # using unstable for now to allow building on linux kernels >= 6.4
+  # switch back to stable once a release containing 04112f65ec4099d43bca8c00acc61f3a2c0e185f is available
 
   src = fetchFromGitHub {
     owner = "tuxedocomputers";
     repo = "tuxedo-keyboard";
-    rev = "v${version}";
-    hash = "sha256-pSGshUyim06Sqkp5QFzhUjeIz/N3aORvVt6DEyzQLaU=";
+    rev = "04112f65ec4099d43bca8c00acc61f3a2c0e185f";
+    hash = "sha256-SkSv9XHIMU+DplzJBegifBB88/AEGSqOf01GX7rtvXM=";
   };
 
   buildInputs = [
