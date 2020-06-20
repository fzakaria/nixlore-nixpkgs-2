From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] tests/eval-test: clean up
Date: Sat, 20 Jun 2020 11:10:49 +0000
Message-ID: <91160.patch.459ac00c6272@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/459ac00c62728c2db61dc080c2f31090215df36a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/eval-test.sh | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/tests/eval-test.sh b/tests/eval-test.sh
index 5be91033b3ff..0e7fca1cc7b1 100755
--- a/tests/eval-test.sh
+++ b/tests/eval-test.sh
@@ -1,19 +1,15 @@
 #!/bin/sh
 
-cd $(dirname $0)/..
+set -e
 
-find=(find . -name default.nix)
+cd "$(dirname "$0")/.."
 
-for profile in `${find[@]}`; do
-    echo evaluating $profile >&2
+for profile in $(find . -name default.nix); do
+  echo evaluating $profile >&2
 
-    nix-build '<nixpkgs/nixos>' \
-        -I nixos-config=tests/eval-test.nix \
-        -I nixos-hardware-profile=$profile \
-        -A system \
-        --dry-run
-
-    if [ $? -ne 0 ]; then
-	exit 1
-    fi
+  nix-build '<nixpkgs/nixos>' \
+    -I nixos-config=tests/eval-test.nix \
+    -I nixos-hardware-profile=$profile \
+    -A system \
+    --dry-run
 done
