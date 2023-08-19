From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] lib/systems: add vendors.solo5
Date: Sat, 19 Aug 2023 01:19:22 +0000
Message-ID: <250073.patch.fd57de7d8725@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/fd57de7d87254c20ec3ba44561083aa3f5bcc245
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
index 49bdb65d39a4..bfc233711b30 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -224,6 +224,7 @@ rec {
     ibm = {};
     knuth = {};
     xilinx = {};
+    solo5 = {};
 
     # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
@@ -444,6 +445,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
+              elemAt l 1 == "solo5" ||
               elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
