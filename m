From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sysbench: avoid using flags specific to the build machine
Date: Wed, 14 Apr 2021 21:08:01 +0000
Message-ID: <119463.patch.66607a5946ab@nixpkgs.nixlore.dev>
In-Reply-To: <119463@nixpkgs.nixlore.dev>
References: <119463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119463/commits/66607a5946ab6942ef6fc2a76c05b0352efebdb5
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #119446.
---
 pkgs/development/tools/misc/sysbench/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
index 2cf8c91d3bf9..1eabc7b27029 100644
--- a/pkgs/development/tools/misc/sysbench/default.nix
+++ b/pkgs/development/tools/misc/sysbench/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     sha256 = "1sanvl2a52ff4shj62nw395zzgdgywplqvwip74ky8q7s6qjf5qy";
   };
 
+  configureFlags = [ "--with-gcc-arch=unknown" ];
+
   enableParallelBuilding = true;
 
   meta = {
