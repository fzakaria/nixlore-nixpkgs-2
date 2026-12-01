From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] wine: include ARM64EC when building aarch64
Date: Tue, 01 Dec 2026 15:42:20 +0000
Message-ID: <596152.patch.2caaa972b55b@nixpkgs.nixlore.dev>
In-Reply-To: <596152@nixpkgs.nixlore.dev>
References: <596152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596152/commits/2caaa972b55b7318bc5488ce44efa9b4ad5f4808
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index a8ffa008231a..5c7fb96ef104 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -79,7 +79,10 @@ in
       mingwGccs = with pkgsCross; [ mingw-msvcrt-x86_64.buildPackages.gcc ];
       monos = [ mono ];
       configureFlags =
-        if pkgs.stdenv.hostPlatform.isAarch64 then [ "--enable-archs=aarch64" ] else [ "--enable-win64" ];
+        if pkgs.stdenv.hostPlatform.isAarch64 then
+          [ "--enable-archs=arm64ec,aarch64" ]
+        else
+          [ "--enable-win64" ];
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
@@ -134,7 +137,7 @@ in
       monos = [ mono ];
       configureFlags =
         if pkgs.stdenv.hostPlatform.isAarch64 then
-          [ "--enable-archs=aarch64,x86_64,i386" ]
+          [ "--enable-archs=arm64ec,aarch64,x86_64,i386" ]
         else
           [ "--enable-archs=x86_64,i386" ];
       platforms = [
