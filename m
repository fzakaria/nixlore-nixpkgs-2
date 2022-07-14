From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix_2_10: disable LTO in static builds
Date: Thu, 14 Jul 2022 22:26:17 +0000
Message-ID: <181535.patch.7584202d77a6@nixpkgs.nixlore.dev>
In-Reply-To: <181535@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535/commits/7584202d77a62bbc04814567f2c8d5fd25c1296f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 07938f69a786..4fa52a64d1e7 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -167,7 +167,7 @@ self = stdenv.mkDerivation {
   ] ++ lib.optionals (!withLibseccomp) [
     # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
     "--disable-seccomp-sandboxing"
-  ] ++ lib.optionals (atLeast210 && stdenv.cc.isGNU) [
+  ] ++ lib.optionals (atLeast210 && stdenv.cc.isGNU && !enableStatic) [
     "--enable-lto"
   ];
 
