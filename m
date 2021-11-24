From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Revert "vmTools: set msize to 128KiB"
Date: Wed, 24 Nov 2021 00:37:42 +0000
Message-ID: <147212.patch.15fff4959e2a@nixpkgs.nixlore.dev>
In-Reply-To: <147212@nixpkgs.nixlore.dev>
References: <147212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147212/commits/15fff4959e2a5c80e48a4936076259d92e07f434
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e2ab6321ed156e0bc9479c118c80db691bff935a.

(cherry picked from commit d818e74b9686a163feec56e1f4ceadce884ee370)
---
 pkgs/build-support/vm/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 22863451087c..91429bdbea26 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1177,7 +1177,6 @@ rec {
   # The default 9P msize value is 8 KiB, which according to QEMU is
   # insufficient and would degrade performance.
   # See: https://wiki.qemu.org/Documentation/9psetup#msize
-  # Use 128KiB which is the default in linux 5.15+
-  # https://github.com/torvalds/linux/commit/9c4d94dc9a64426d2fa0255097a3a84f6ff2eebe
-  default9PMsizeBytes = 128 * 1024;
+  # Use 500 KiB as a conservative default, see also https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-953848731
+  default9PMsizeBytes = 512000;
 }
