From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: desktop files not built for emulation
Date: Mon, 25 Jan 2021 17:59:56 +0000
Message-ID: <110800.patch.910f569759f9@nixpkgs.nixlore.dev>
In-Reply-To: <110800@nixpkgs.nixlore.dev>
References: <110800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110800/commits/910f569759f935d0b7c80a081244937f8c81e9e8
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qemu will only install desktop files on "system" builds,
if you build qemu for emulation (eg: aarch64-linux-user) as
it is used for nix emulated builds, build will fail with error:
  rm: cannot remove '/nix/store/nzwv6nkzidyp6vvclip70a5kw1vlvwpp-qemu-5.2.0/share/applications/qemu.desktop': No such file or directory

As it is not installed.

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/applications/virtualization/qemu/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 61ebe2ceec75..d94223f3d845 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -143,7 +143,8 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     # the .desktop is both invalid and pointless
-    rm $out/share/applications/qemu.desktop
+    [ ! -f $out/share/applications/qemu.desktop ] || \
+        rm $out/share/applications/qemu.desktop
 
     # copy qemu-ga (guest agent) to separate output
     mkdir -p $ga/bin
