From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix metrics job
Date: Mon, 27 Sep 2021 14:35:59 +0000
Message-ID: <139633.patch.39d038d14d05@nixpkgs.nixlore.dev>
In-Reply-To: <139633@nixpkgs.nixlore.dev>
References: <139633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139633/commits/39d038d14d05c9095808b3230980d64181d9a096
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was failing because the pager wasn't set, causing the message

  error: executing '': No such file or directory

to pollute the JSON output.

https://hydra.nixos.org/build/154768851

Issue #76776.
---
 pkgs/top-level/metrics.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 590a24fb2b0c..c045439da1ab 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -9,6 +9,7 @@ runCommand "nixpkgs-metrics"
   }
   ''
     export NIX_STATE_DIR=$TMPDIR
+    export NIX_PAGER=
     nix-store --init
 
     mkdir -p $out/nix-support
@@ -24,13 +25,11 @@ runCommand "nixpkgs-metrics"
         # Redirect stdout to /dev/null to avoid hitting "Output Limit
         # Exceeded" on Hydra.
         nix-env.qaDrv|nix-env.qaDrvAggressive)
-          NIX_SHOW_STATS=1 time -o stats-time "$@" 2>stats-nix >/dev/null ;;
+          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats-nix time -o stats-time "$@" >/dev/null ;;
         *)
-          NIX_SHOW_STATS=1 time -o stats-time "$@" 2>stats-nix ;;
+          NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats-nix time -o stats-time "$@" ;;
       esac
 
-      sed '/^warning:/d' -i stats-nix
-
       cat stats-nix; echo; cat stats-time; echo
 
       x=$(jq '.cpuTime' < stats-nix)
