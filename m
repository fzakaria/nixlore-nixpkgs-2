From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: disable more logging
Date: Sat, 22 May 2021 06:19:13 +0000
Message-ID: <123979.patch.bf216337be40@nixpkgs.nixlore.dev>
In-Reply-To: <123979@nixpkgs.nixlore.dev>
References: <123979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123979/commits/bf216337be40e6e95a09b1add3b3195c2d358cd6
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager enables more_logging by default, disable it for the
distribution build. Also done by Arch Linux, see [1].

[1]: https://github.com/archlinux/svntogit-packages/blob/991cd7dbed386bf253958c78e29ef9432192855b/trunk/PKGBUILD#L71
---
 pkgs/tools/networking/networkmanager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 11c5462ab202..5ba5816753e7 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -51,6 +51,7 @@ in stdenv.mkDerivation rec {
     "-Dlibaudit=yes-disabled-by-default"
     # We don't use firewalld in NixOS
     "-Dfirewalld_zone=false"
+    "-Dmore_logging=false"
   ];
 
   patches = [
