From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpuid: fix build for netbsd
Date: Tue, 18 Oct 2022 00:03:31 +0000
Message-ID: <196494.patch.220509b95c8c@nixpkgs.nixlore.dev>
In-Reply-To: <196494@nixpkgs.nixlore.dev>
References: <196494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196494/commits/220509b95c8c58e05bc7ddacccf099cc73a2fbdd
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building for netbsd requires explicitly linking against pthread

Fixes pkgsCross.x86_64-netbsd.libcpuid
---
 pkgs/tools/misc/libcpuid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/libcpuid/default.nix b/pkgs/tools/misc/libcpuid/default.nix
index e7fb2b4da799..0816de4446c4 100644
--- a/pkgs/tools/misc/libcpuid/default.nix
+++ b/pkgs/tools/misc/libcpuid/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  NIX_LDFLAGS = lib.optional stdenv.hostPlatform.isNetBSD "-lpthread";
+
   meta = with lib; {
     homepage = "http://libcpuid.sourceforge.net/";
     description = "A small C library for x86 CPU detection and feature extraction";
