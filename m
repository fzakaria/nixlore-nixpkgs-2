From: "Jonathan Strickland" <djanatyn@zubkoland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linuxPackages.gvusb2: fix installPhase
Date: Sat, 16 Jan 2021 19:08:35 +0000
Message-ID: <109560.patch.59391f0d2067@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/59391f0d20675711ec31346a1c6c8b567d5d91e1
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/linux/gvusb2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index 378b340cfde4..631d1d81c3d9 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -25,8 +25,8 @@ in stdenv.mkDerivation rec {
   ] ++ (optional (versionOlder kernel.version "5.7") ./vfl_type_grabber.patch);
 
   installPhase = ''
-    install -D {,$out/${kerneldir}/extra/}gvusb2-sound.ko
-    install -D {,$out/${kerneldir}/extra/}gvusb2-video.ko
+    install -D gvusb2-sound.ko $out/${kerneldir}/extra/gvusb2-sound.ko
+    install -D gvusb2-video.ko $out/${kerneldir}/extra/gvusb2-video.ko
   '';
 
   meta = with lib; {
