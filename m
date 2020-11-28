From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs: Unmark broken on 5.9.x
Date: Sat, 28 Nov 2020 15:33:51 +0000
Message-ID: <105238.patch.2a2f418cd105@nixpkgs.nixlore.dev>
In-Reply-To: <105238@nixpkgs.nixlore.dev>
References: <105238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105238/commits/2a2f418cd10524eaf5119301627c03cf8184d30a
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index d818693d1705..3d6d9571c6a8 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -183,7 +183,6 @@ let
         license = licenses.cddl;
         platforms = platforms.linux;
         maintainers = with maintainers; [ jcumming wizeman fpletz globin ];
-        broken = if kernel == null then false else kernel.kernelAtLeast "5.9";
       };
     };
 in {
