From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghdl: use gnat11 to unbreak build
Date: Sun, 31 Jul 2022 22:02:10 +0000
Message-ID: <184352.patch.11f01bfcdc33@nixpkgs.nixlore.dev>
In-Reply-To: <184352@nixpkgs.nixlore.dev>
References: <184352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184352/commits/11f01bfcdc33cc4430cc6776976ab5b51ffcb490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghdl-1.0.0 does not build with gnat12.  The fixes appear to be
upstream, but are spread across several patches.  I tried
cherry-picking the following:

  https://github.com/ghdl/ghdl/pull/2057/commits/4c3825daf54f81433e5de46cc25fdfac7189ffab.patch
  https://github.com/ghdl/ghdl/pull/2057/commits/8c5689b93e68ac34cdf7dd089a3990ae22f0049c.patch
  https://github.com/ghdl/ghdl/commit/f8b87697e8b893b6293ebbfc34670c32bfb49397.patch
  https://github.com/ghdl/ghdl/commit/54a18dda071449e80982da9e31be4685da30f0ed.patch

... but eventually ran up against a failure in a file which had been
deleted from upstream prior to their "fix gnat12" push, so there is no
simple cherry-pick.

Let's fall back to gnat11 until we can update to a newer ghdl.
---
 pkgs/development/compilers/ghdl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
index 266ee97a2e90..967c069ec46c 100644
--- a/pkgs/development/compilers/ghdl/default.nix
+++ b/pkgs/development/compilers/ghdl/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, fetchFromGitHub, fetchpatch, callPackage, gnat, zlib, llvm, lib
+{ stdenv, fetchFromGitHub, fetchpatch, callPackage, gnat11, zlib, llvm, lib
 , backend ? "mcode" }:
 
 assert backend == "mcode" || backend == "llvm";
 
+let gnat = gnat11; in  # ghdl-1.0.0 does not build with gnat12
 stdenv.mkDerivation rec {
   pname = "ghdl-${backend}";
   version = "1.0.0";
