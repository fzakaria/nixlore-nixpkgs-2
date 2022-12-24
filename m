From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 83/85] systemd: 250.8 -> 250.9
Date: Sat, 24 Dec 2022 16:35:49 +0000
Message-ID: <207589.patch.79decf8ea0dc@nixpkgs.nixlore.dev>
In-Reply-To: <207589@nixpkgs.nixlore.dev>
References: <207589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207589/commits/79decf8ea0dc9ff6e077e6fb3032302a2e0a1882
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/systemd/systemd-stable/compare/v250.8...v250.9

also fixes an security issue with systemd-coredump:
https://www.openwall.com/lists/oss-security/2022/12/21/3

250.9 added optional support for `libqrencode.so.3` too, so handle that
too.
---
 pkgs/os-specific/linux/systemd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 63d4548b792d..d2163f74c33e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -126,7 +126,7 @@ assert withCryptsetup -> (cryptsetup != null);
 let
   wantCurl = withRemote || withImportd;
   wantGcrypt = withResolved || withImportd;
-  version = "250.8";
+  version = "250.9";
 
   # Bump this variable on every (major) version change. See below (in the meson options list) for why.
   # command:
@@ -143,7 +143,7 @@ stdenv.mkDerivation {
     owner = "systemd";
     repo = "systemd-stable";
     rev = "v${version}";
-    sha256 = "sha256-16PkAl0amLfdZ0L55opHdhXylKKof7RUlOJ/jDeRQko=";
+    sha256 = "sha256-38NCLEt33GcGiaUVl8AftcLCWcCQHmzTYwm5BJmldVU=";
   };
 
   # On major changes, or when otherwise required, you *must* reformat the patches,
@@ -259,6 +259,7 @@ stdenv.mkDerivation {
 
           # We did never provide support for libxkbcommon & qrencode
           { name = "libxkbcommon.so.0"; pkg = null; }
+          { name = "libqrencode.so.3"; pkg = null; }
           { name = "libqrencode.so.4"; pkg = null; }
 
           # We did not provide libpwquality before so it is safe to disable it for
