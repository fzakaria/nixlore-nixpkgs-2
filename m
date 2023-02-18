From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "setup-hooks/reproducible-builds.sh: NIX_OUTPATH_USED_AS_RANDOM_SEED"
Date: Sat, 18 Feb 2023 10:32:02 +0000
Message-ID: <216935.patch.2c28b499338f@nixpkgs.nixlore.dev>
In-Reply-To: <216935@nixpkgs.nixlore.dev>
References: <216935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216935/commits/2c28b499338f0c3069570ac719a93c91f8ad902a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/reproducible-builds.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
index 5e27ce8a25fe..7b52f84df67b 100644
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -3,8 +3,7 @@
 # derivation and not easily collide with other builds.
 # We also truncate the hash so that it cannot cause reference cycles.
 NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
-    randSeed=${NIX_OUTPATH_USED_AS_RANDOM_SEED:-$out}
-    outbase="${randSeed##*/}"
+    outbase="${out##*/}"
     randomseed="${outbase:0:10}"
     echo $randomseed
 )"
