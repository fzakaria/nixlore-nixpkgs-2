From: "sophrosyne97" <joshuaortiz@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vhd2vl: fix build error
Date: Sun, 08 Aug 2021 10:16:15 +0000
Message-ID: <133111.patch.0c6243e00ff1@nixpkgs.nixlore.dev>
In-Reply-To: <133111@nixpkgs.nixlore.dev>
References: <133111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133111/commits/0c6243e00ff1a48b080145702ea6223446b29c1b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c2c7038919a0e4a5802ab04a12302d4c73b13b2)
---
 pkgs/applications/science/electronics/vhd2vl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
index adce30551071..83657d729f6f 100644
--- a/pkgs/applications/science/electronics/vhd2vl/default.nix
+++ b/pkgs/applications/science/electronics/vhd2vl/default.nix
@@ -4,6 +4,7 @@
 , bison
 , flex
 , verilog
+, which
 }:
 
 stdenv.mkDerivation rec {
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     verilog
+    which
   ];
 
   installPhase = ''
