From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verilator: symlink components needed for compilation to default places
Date: Sat, 05 Jun 2021 18:32:48 +0000
Message-ID: <125830.patch.d30952788bc7@nixpkgs.nixlore.dev>
In-Reply-To: <125830@nixpkgs.nixlore.dev>
References: <125830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125830/commits/d30952788bc7b4fba5887a73c87a917bd974be79
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use verilator to compile a verilog file along with a
testing/simulating suite, verilator's output generated makefile
expects to find the `#include <verilator-specific>` headers in
$out/include, but by default they are placed in
$out/share/verilator/include. The same goes for the verilator_includer
perl script.

Figured this out with the aid of:
https://www.cl.cam.ac.uk/~jrrk2/docs/untether-v0.2/verilator/
---
 .../applications/science/electronics/verilator/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index 5039b842f416..8c0861102dd3 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
       src/vlcovgen
   '';
 
+  # Tools that are built during build phase, but need to be manually linked or
+  # copied to the correct location.
+  postInstall = ''
+    ln -s $out/share/verilator/include $out/include
+    ln -s $out/share/verilator/bin/verilator_includer $out/bin/verilator_includer
+  '';
+
   meta = with lib; {
     description = "Fast and robust (System)Verilog simulator/compiler";
     homepage    = "https://www.veripool.org/wiki/verilator";
