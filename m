From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/os-specific/linux/bluez/default.nix
Date: Fri, 26 Mar 2021 11:08:08 +0000
Message-ID: <117680.patch.29e8f21dc736@nixpkgs.nixlore.dev>
In-Reply-To: <117680@nixpkgs.nixlore.dev>
References: <117680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117680/commits/29e8f21dc7366f2d031bc5342faacbb49df7aa52
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index d4f5a1287b3a..96f9f23e97e0 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -46,6 +46,7 @@ in stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ] ++ lib.optional doCheck "test";
 
   patches = [
+    # Fixes https://github.com/NixOS/nixpkgs/issues/117663
     (fetchpatch {
       name = "disconnect-fix.patch";
       url = "https://github.com/bluez/bluez/commit/28ddec8d6b829e002fa268c07b71e4c564ba9e16.patch";
