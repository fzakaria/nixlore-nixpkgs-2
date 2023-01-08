From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linux_xanmod: note on Multigen. LRU being on by default
Date: Sun, 08 Jan 2023 14:40:16 +0000
Message-ID: <209700.patch.f994bf39f957@nixpkgs.nixlore.dev>
In-Reply-To: <209700@nixpkgs.nixlore.dev>
References: <209700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209700/commits/f994bf39f9579a55ac0d6457b81b6b57caf82de7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be2ee8b4a485a56b98cf71583c3cb96acd5fbc0c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index cd1c82778072..7450dab107a2 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -33,7 +33,8 @@ let
       TCP_CONG_BBR2 = yes;
       DEFAULT_BBR2 = yes;
 
-      # Google's Multigenerational LRU framework
+      # Multigenerational LRU framework
+      # This can be removed when the LTS variant reaches version >= 6.1 (since it's on by default then)
       LRU_GEN = yes;
       LRU_GEN_ENABLED = yes;
 
