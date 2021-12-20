From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genericBuild: Output timestamp to get elapsed time for each phase
Date: Mon, 20 Dec 2021 05:19:21 +0000
Message-ID: <151387.patch.e6f03258278a@nixpkgs.nixlore.dev>
In-Reply-To: <151387@nixpkgs.nixlore.dev>
References: <151387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151387/commits/e6f03258278a6ee16ffb7e76c4cf765a3aa60815
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index f90d9020f89f..7a1113b1b496 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1321,7 +1321,8 @@ genericBuild() {
         if [[ "$curPhase" = distPhase && -z "${doDist:-}" ]]; then continue; fi
 
         if [[ -n $NIX_LOG_FD ]]; then
-            echo "@nix { \"action\": \"setPhase\", \"phase\": \"$curPhase\" }" >&$NIX_LOG_FD
+            TIMESTAMP=$(date +"%s")
+            echo "@nix { \"action\": \"setPhase\", \"phase\": \"$curPhase\" , \"timestamp\": $TIMESTAMP }" >&$NIX_LOG_FD
         fi
 
         showPhaseHeader "$curPhase"
@@ -1335,6 +1336,10 @@ genericBuild() {
             cd "${sourceRoot:-.}"
         fi
     done
+    if [[ -n $NIX_LOG_FD ]]; then
+        TIMESTAMP=$(date +"%s")
+        echo "@nix { \"timestamp\": $TIMESTAMP }" >&$NIX_LOG_FD
+    fi
 }
 
 
