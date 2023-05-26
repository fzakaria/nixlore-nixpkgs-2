From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernelPatches.make-maple-state-reusable-after-mas_empty_area: drop
Date: Fri, 26 May 2023 15:19:59 +0000
Message-ID: <234237.patch.8d1f8e69d455@nixpkgs.nixlore.dev>
In-Reply-To: <234237@nixpkgs.nixlore.dev>
References: <234237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234237/commits/8d1f8e69d455d9a07d23c18b77768c955445caca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer used.

(cherry picked from commit 1e73fcbebfa5d791bf7782a5bf00a28f565b4d75)
---
 ...-state-reusable-after-mas_empty_area.patch | 21 -------------------
 pkgs/os-specific/linux/kernel/patches.nix     |  6 ------
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/make-maple-state-reusable-after-mas_empty_area.patch

diff --git a/pkgs/os-specific/linux/kernel/make-maple-state-reusable-after-mas_empty_area.patch b/pkgs/os-specific/linux/kernel/make-maple-state-reusable-after-mas_empty_area.patch
deleted file mode 100644
index 47e1bbbd5a68..000000000000
--- a/pkgs/os-specific/linux/kernel/make-maple-state-reusable-after-mas_empty_area.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/lib/maple_tree.c
-+++ b/lib/maple_tree.c
-@@ -5317,15 +5317,9 @@
- 
- 	mt = mte_node_type(mas->node);
- 	pivots = ma_pivots(mas_mn(mas), mt);
--	if (offset)
--		mas->min = pivots[offset - 1] + 1;
--
--	if (offset < mt_pivots[mt])
--		mas->max = pivots[offset];
--
--	if (mas->index < mas->min)
--		mas->index = mas->min;
--
-+	min = mas_safe_min(mas, pivots, offset);
-+	if (mas->index < min)
-+		mas->index = min;
- 	mas->last = mas->index + size - 1;
- 	return 0;
- }
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 2330db4e68c3..f2225096dd5c 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -58,12 +58,6 @@
     patch = ./export-rt-sched-migrate.patch;
   };
 
-  # https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git/patch/?id=39bf07d812b888b23983a9443ad967ca9b61551d
-  make-maple-state-reusable-after-mas_empty_area = {
-    name = "make-maple-state-reusable-after-mas_empty_area";
-    patch = ./make-maple-state-reusable-after-mas_empty_area.patch;
-  };
-
   fix-em-ice-bonding = {
     name = "fix-em-ice-bonding";
     patch = ./fix-em-ice-bonding.patch;
