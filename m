From: "MoritzBoehme" <mr.x@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] synology-drive: refactor arguments
Date: Sun, 17 Oct 2021 11:20:53 +0000
Message-ID: <141977.patch.fa3f8db5f66a@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/fa3f8db5f66af91d53d958dbb7057452d76336ec
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguments are now listed in the used order. Removed stdenv, as it is not needed.
---
 pkgs/applications/networking/synology-drive/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
index 9ff6fc5d0cf8..da01212ffdb1 100644
--- a/pkgs/applications/networking/synology-drive/default.nix
+++ b/pkgs/applications/networking/synology-drive/default.nix
@@ -1,4 +1,4 @@
-{ autoPatchelfHook, dpkg, fetchurl, glibc, lib, gnome, qt5, stdenv, }:
+{ lib, qt5, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
 
 qt5.mkDerivation rec {
   pname = "synology-drive";
