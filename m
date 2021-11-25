From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lib/tests: `export` separately from assignment
Date: Thu, 25 Nov 2021 20:41:26 +0000
Message-ID: <147412.patch.6d53055cb742@nixpkgs.nixlore.dev>
In-Reply-To: <147412@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412/commits/6d53055cb742e2b04511382f9cdbf9e41ec41f14
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids hiding the exit code from the assignment. See
<https://github.com/koalaman/shellcheck/wiki/SC2155>.
---
 lib/tests/sources.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 1f63cac5005a..e148d023c854 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -9,10 +9,11 @@ die() {
 }
 
 if test -n "${TEST_LIB:-}"; then
-  export NIX_PATH=nixpkgs="$(dirname "$TEST_LIB")"
+  NIX_PATH=nixpkgs="$(dirname "$TEST_LIB")"
 else
-  export NIX_PATH=nixpkgs="$(cd $(dirname ${BASH_SOURCE[0]})/../..; pwd)"
+  NIX_PATH=nixpkgs="$(cd $(dirname ${BASH_SOURCE[0]})/../..; pwd)"
 fi
+export NIX_PATH
 
 work="$(mktemp -d)"
 clean_up() {
