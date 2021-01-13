From: "yangm2" <yangm2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: 4.100 -> 4.108
Date: Wed, 13 Jan 2021 05:33:10 +0000
Message-ID: <109249.patch.fadd2aa2d490@nixpkgs.nixlore.dev>
In-Reply-To: <109249@nixpkgs.nixlore.dev>
References: <109249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109249/commits/fadd2aa2d49087d5189c1af58bf25422ef1f40dd
X-GitHub-Login: yangm2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/verilator/default.nix            | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index 27423e753080..a92cba54f876 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -1,21 +1,22 @@
 { lib, stdenv, fetchurl
-, perl, flex, bison
+, perl, flex, bison, python3
 }:
 
 stdenv.mkDerivation rec {
   pname = "verilator";
-  version = "4.100";
+  version = "4.108";
 
   src = fetchurl {
     url    = "https://www.veripool.org/ftp/${pname}-${version}.tgz";
-    sha256 = "0vg1gk1hqlnz74gfpf57588758myxvhqzi37yl4vqjcq40r83nr2";
+    sha256 = "00i7am41w9v4smhl64z7s95wdb55f684y89mc0hbc07j1ggc33lf";
   };
 
   enableParallelBuilding = true;
-  buildInputs = [ perl ];
+  buildInputs = [ perl python3 ];
   nativeBuildInputs = [ flex bison ];
 
   # these tests need some interpreter paths patched early on...
+  # see https://github.com/NixOS/nix/issues/1205
   doCheck = false;
   checkTarget = "test";
 
