From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linuxPackages.gvusb2: fix kernel reference
Date: Sat, 16 Jan 2021 19:08:39 +0000
Message-ID: <109560.patch.e9cacce0a3f1@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/e9cacce0a3f17795b1b318384e6ce13dfac8c43d
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gvusb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index f1b6260952d7..90b75ae5db68 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
 
   patches = [
     ./Makefile.patch
-  ] ++ (lib.optional (lib.versionOlder lib.kernel.version "5.7") ./vfl_type_grabber.patch);
+  ] ++ (lib.optional (lib.versionOlder kernel.version "5.7") ./vfl_type_grabber.patch);
 
   installPhase = ''
     install -D gvusb2-sound.ko $out/${kerneldir}/extra/gvusb2-sound.ko
