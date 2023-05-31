From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] lib/systems: add vendors.solo5
Date: Wed, 31 May 2023 16:54:04 +0000
Message-ID: <235230.patch.19d9620d234c@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/19d9620d234cdcc55ecb597880b8415d952ac3a4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this commit, we now parse or reject the following identically
to gnu-config:

- aarch64-solo5-none (accept)
- aarch64-solo5-none-elf (reject)

Closes #165836.
---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b0fdf81e77c4..c727763ef1f3 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -233,6 +233,7 @@ rec {
     ibm = {};
     knuth = {};
     xilinx = {};
+    solo5 = {};
 
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
@@ -453,6 +454,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
+              elemAt l 1 == "solo5" ||
               elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
