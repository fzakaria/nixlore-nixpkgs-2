From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use arch that actually builds
Date: Thu, 31 Mar 2022 06:43:37 +0000
Message-ID: <166535.patch.06fe4a467925@nixpkgs.nixlore.dev>
In-Reply-To: <166535@nixpkgs.nixlore.dev>
References: <166535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166535/commits/06fe4a467925c0ea487a23972b92c2683d096ee1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 4f0d359a258a..57ef271b054d 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -392,8 +392,11 @@ rec {
 
   apple-m1 = {
     gcc = {
-      # Extracted from `/usr/bin/clang -E - -mcpu=apple-m1 -###`
-      arch = "armv8.5a+fp-armv8+neon+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+zcm+zcz+fullfp16+sm4+sha3+sha2+aes";
+      # Extracted from `/usr/bin/clang -E - -mcpu=apple-m1 -###`:
+      # armv8.5a+fp-armv8+neon+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+zcm+zcz+fullfp16+sm4+sha3+sha2+aes
+      # Removed +fp-armv8+neon+zcm+zcz+fullfp16 because clang doesn't know about them when they're used in mcpu?
+      arch = "armv8.5a+crc+crypto+dotprod+fp16fml+ras+lse+rdm+rcpc+sm4+sha3+sha2+aes";
+
       # Newest AppleSilicon CPU llvm11 knows about
       # FIXME: Set to apple-m1 once llvm12 is default
       cpu = "apple-a13";
