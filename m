From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] multiple-outputs.sh: Apply suggestions from code review
Date: Mon, 16 Jan 2023 12:01:41 +0000
Message-ID: <211082.patch.c696a19bfa67@nixpkgs.nixlore.dev>
In-Reply-To: <211082@nixpkgs.nixlore.dev>
References: <211082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211082/commits/c696a19bfa6789b7d9a65a1b035e5c403abae8c5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index fc1bb3e16458..3a318933f138 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -19,13 +19,15 @@ _assignFirst() {
         if [ -n "${!var-}" ]; then eval "${varName}"="${var}"; return; fi
     done
     echo
-    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}. The following variables were all unset or empty: $*."
+    echo "error: _assignFirst: could not find a non-empty variable to assign to ${varName}."
+    echo "       The following variables were all unset or empty:"
+    echo "           $*"
     if [ -z "${out:-}" ]; then
         echo '       If you do not want an "out" output in your derivation, make sure to define'
         echo '       the other specific required outputs. This can be achieved by picking one'
-        echo "       of $* to add as an output."
+        echo "       of the above as an output."
         echo '       You do not have to remove "out" if you want to have a different default'
-        echo '        output, as it is the first output in `outputs` that is the default output.'
+        echo '       output, because the first output is taken as a default.'
         echo
     fi
     return 1 # none found
