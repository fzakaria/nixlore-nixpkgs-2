From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers/scripts/rebuild-amount.sh: report parallelism setting
Date: Mon, 13 Sep 2021 22:27:04 +0000
Message-ID: <137695.patch.50967959a451@nixpkgs.nixlore.dev>
In-Reply-To: <137695@nixpkgs.nixlore.dev>
References: <137695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137695/commits/50967959a451b38b7597140f05b110c9b53ad76f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This slightly helps discovering parallelism support.
---
 maintainers/scripts/rebuild-amount.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
index ca89e08073e8..cc6a7014ef80 100755
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -21,7 +21,7 @@ fi
 parallel="$(echo 'config.rebuild-amount.parallel or false' | nix-repl . 2>/dev/null \
 			| grep -v '^\(nix-repl.*\)\?$' | tail -n 1 || true)"
 
-echo "Estimating rebuild amount by counting changed Hydra jobs."
+echo "Estimating rebuild amount by counting changed Hydra jobs (parallel=$parallel)."
 
 toRemove=()
 
