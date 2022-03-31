From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] platforms: use native arch parameters for apple-m1
Date: Thu, 31 Mar 2022 06:43:36 +0000
Message-ID: <166535.patch.518ca7a746b9@nixpkgs.nixlore.dev>
In-Reply-To: <166535@nixpkgs.nixlore.dev>
References: <166535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166535/commits/518ca7a746b942f8abfeadc616c2e36925923e17
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should allow clang to better optimise for the only aarch64-darwin CPU µarch

Closes https://github.com/NixOS/nixpkgs/issues/166401
---
 lib/systems/platforms.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 04d55416242e..4f0d359a258a 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -392,7 +392,10 @@ rec {
 
   apple-m1 = {
     gcc = {
-      arch = "armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc";
+      # Extracted from `/usr/bin/clang -E - -mcpu=apple-m1 -###`
+      arch = "armv8.5a+fp-armv8+neon+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+zcm+zcz+fullfp16+sm4+sha3+sha2+aes";
+      # Newest AppleSilicon CPU llvm11 knows about
+      # FIXME: Set to apple-m1 once llvm12 is default
       cpu = "apple-a13";
     };
   };
