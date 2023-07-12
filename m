From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: make it compatible with bcachefs
Date: Wed, 12 Jul 2023 13:44:14 +0000
Message-ID: <243075.patch.728684c62e1f@nixpkgs.nixlore.dev>
In-Reply-To: <243075@nixpkgs.nixlore.dev>
References: <243075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243075/commits/728684c62e1fb59b88f473d62bb39a0fbe31ee42
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the existence of `kmem_cache_alloc` in bcachefs codebase, you need to undefine the symbol
to make it usable by the ZFS module.
---
 pkgs/os-specific/linux/zfs/generic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 347b4a299710..5e4016f50cec 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -60,6 +60,13 @@ stdenv'.mkDerivation {
       url = "https://github.com/openzfs/zfs/commit/1f19826c9ac85835cbde61a7439d9d1fefe43a4a.patch";
       sha256 = "XEaK227ubfOwlB2s851UvZ6xp/QOtYUWYsKTkEHzmo0=";
     })
+    # Detailed rationale: https://github.com/openzfs/zfs/pull/15143
+    # This fixes a macro redefinition induced by a macro collision between bcachefs and ZFS codebases.
+    (fetchpatch {
+      name = "bcachefs-compat.patch";
+      url = "https://github.com/openzfs/zfs/pull/15143/commits/97bc0476dcb23db731d639e1eecdd6abe00a3291.patch";
+      hash = "sha256-UXm6d3UjOoCSEHWXMKeKzRxRO4GI9Sa4/+wtYJaBbfE=";
+    })
   ] ++ extraPatches;
 
   postPatch = optionalString buildKernel ''
