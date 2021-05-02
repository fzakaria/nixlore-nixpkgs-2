From: "loucass003" <loucass003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update to B3 (official/stable) release
Date: Sun, 02 May 2021 13:15:33 +0000
Message-ID: <121509.patch.1ee3ac424317@nixpkgs.nixlore.dev>
In-Reply-To: <121509@nixpkgs.nixlore.dev>
References: <121509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121509/commits/1ee3ac42431790064d30c72b8a9cdbdecf4ecac7
X-GitHub-Login: loucass003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/looking-glass-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 345018bbe4ef..6d2096cddf2b 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, SDL2, SDL2_ttf, spice-protocol
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, SDL2, SDL2_ttf, spice-protocol, wayland-protocols
 , fontconfig, libX11, freefont_ttf, nettle, libpthreadstubs, libXau, libXdmcp
 , libXi, libXext, wayland, wayland-protocols, libffi, libGLU, libXScrnSaver
 , expat, libbfd
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   patchFlags = "-p2";
 
   sourceRoot = "source/client";
-  NIX_CFLAGS_COMPILE = "-mavx"; # Fix some sort of AVX compiler problem.
+  NIX_CFLAGS_COMPILE = "-mavx -Wno-maybe-uninitialized"; # Fix some sort of AVX compiler problem.
 
   meta = with lib; {
     description = "A KVM Frame Relay (KVMFR) implementation";
