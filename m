From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc11: downgrade to 11.2.0 also on x86_64-darwin
Date: Fri, 06 May 2022 09:44:54 +0000
Message-ID: <171792.patch.976e65456a25@nixpkgs.nixlore.dev>
In-Reply-To: <171792@nixpkgs.nixlore.dev>
References: <171792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171792/commits/976e65456a25614b4823349be44c24658fce2dce
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/175546330
---
 pkgs/development/compilers/gcc/11/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
index ba4b10cf73ea..607c9eeac2f0 100644
--- a/pkgs/development/compilers/gcc/11/default.nix
+++ b/pkgs/development/compilers/gcc/11/default.nix
@@ -56,7 +56,8 @@ let majorVersion = "11";
     # updated version is not available. Keep aarch64-darwin on 11.2.0 so the
     # large body of packages which depend on gfortran are still functional
     # until GCC 12 is the default.
-    version = if (stdenv.isDarwin && stdenv.isAarch64) then
+    # On x86_64-darwin, building libgcc suffers from some different issues with 11.3.0.
+    version = if stdenv.isDarwin then
       "${majorVersion}.2.0" else "${majorVersion}.3.0";
 
     inherit (stdenv) buildPlatform hostPlatform targetPlatform;
@@ -96,7 +97,7 @@ stdenv.mkDerivation ({
 
   src = fetchurl {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
-    sha256 = if (stdenv.isDarwin && stdenv.isAarch64)
+    sha256 = if stdenv.isDarwin
       then "sha256-0I7cU2tUw3KhAQ/2YZ3SdMDxYDqkkhK6IPeqLNo2+os="
       else "sha256-tHzygYaR9bHiHfK7OMeV+sLPvWQO3i0KXhyJ4zijrDk=";
   };
