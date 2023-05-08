From: "fbewivpjsbsby" <132867585+fbewivpjsbsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phantomsocks: fix build tag
Date: Mon, 08 May 2023 05:41:40 +0000
Message-ID: <230615.patch.211f15a271fe@nixpkgs.nixlore.dev>
In-Reply-To: <230615@nixpkgs.nixlore.dev>
References: <230615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230615/commits/211f15a271fe2e300aef7daa688d5060ac41ea46
X-GitHub-Login: fbewivpjsbsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/phantomsocks/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/networking/phantomsocks/default.nix b/pkgs/tools/networking/phantomsocks/default.nix
index fc8fef3a14b8..6f3c3ad9a336 100644
--- a/pkgs/tools/networking/phantomsocks/default.nix
+++ b/pkgs/tools/networking/phantomsocks/default.nix
@@ -1,6 +1,11 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, stdenv
+, libpcap
+# Cann't be build with both pcap and rawsocket tags
+, withPcap ? (!stdenv.isLinux && !withRawsocket)
+, withRawsocket ? (stdenv.isLinux && !withPcap)
 }:
 
 buildGoModule rec {
@@ -16,6 +21,13 @@ buildGoModule rec {
 
   vendorHash = "sha256-c0NQfZuMMWz1ASwFBcpMNjxZwXLo++gMYBiNgvT8ZLQ=";
 
+  ldflags = [
+    "-s" "-w"
+  ];
+  buildInputs = lib.optional withPcap libpcap;
+  tags = lib.optional withPcap "pcap"
+    ++ lib.optional withRawsocket "rawsocket";
+
   meta = with lib;{
     homepage = "https://github.com/macronut/phantomsocks";
     description = "A cross-platform proxy client/server for Linux/Windows/macOS";
