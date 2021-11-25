From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lib/tests: Avoid assigning an array to a string
Date: Thu, 25 Nov 2021 20:41:31 +0000
Message-ID: <147412.patch.40ae711f7387@nixpkgs.nixlore.dev>
In-Reply-To: <147412@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412/commits/40ae711f7387565b6be25d6d34424f9ede0154a0
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per <https://github.com/koalaman/shellcheck/wiki/SC2124>.
---
 lib/tests/modules.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index bcaa0d3ae18d..527e49032843 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -14,14 +14,14 @@ fail=0
 evalConfig() {
     local attr=$1
     shift
-    local script="import ./default.nix { modules = [ $@ ];}"
+    local script="import ./default.nix { modules = [ $* ];}"
     nix-instantiate --timeout 1 -E "$script" -A "$attr" --eval-only --show-trace --read-write-mode
 }
 
 reportFailure() {
     local attr=$1
     shift
-    local script="import ./default.nix { modules = [ $@ ];}"
+    local script="import ./default.nix { modules = [ $* ];}"
     echo 2>&1 "$ nix-instantiate -E '$script' -A '$attr' --eval-only"
     evalConfig "$attr" "$@"
     fail=$((fail + 1))
