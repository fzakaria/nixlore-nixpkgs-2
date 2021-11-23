From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Revert "vmTools: set msize to 16KiB temporarily"
Date: Tue, 23 Nov 2021 20:32:00 +0000
Message-ID: <147180.patch.f94f27ac4d71@nixpkgs.nixlore.dev>
In-Reply-To: <147180@nixpkgs.nixlore.dev>
References: <147180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147180/commits/f94f27ac4d71b4fe029ffe0a3f8418dba6df50a5
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d1c3a49fdd110aee082467af8e9ae8213613971e.
---
 pkgs/build-support/vm/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 3f176db36c2b..22863451087c 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1179,6 +1179,5 @@ rec {
   # See: https://wiki.qemu.org/Documentation/9psetup#msize
   # Use 128KiB which is the default in linux 5.15+
   # https://github.com/torvalds/linux/commit/9c4d94dc9a64426d2fa0255097a3a84f6ff2eebe
-  # TODO: actually set it to 128KiB, it was causing failures in many tests due to memory usage
-  default9PMsizeBytes = 16 * 1024;
+  default9PMsizeBytes = 128 * 1024;
 }
