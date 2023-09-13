From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] lib.fileset: Use a nix-shell shebang for benchmark.sh
Date: Wed, 13 Sep 2023 21:42:43 +0000
Message-ID: <255025.patch.e05cf4718444@nixpkgs.nixlore.dev>
In-Reply-To: <255025@nixpkgs.nixlore.dev>
References: <255025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255025/commits/e05cf47184441438c7527b0f2986fa4a89cc86e0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/benchmark.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/fileset/benchmark.sh b/lib/fileset/benchmark.sh
index 19aae31cb6c5..ee861ad3c382 100755
--- a/lib/fileset/benchmark.sh
+++ b/lib/fileset/benchmark.sh
@@ -1,4 +1,5 @@
-#!/usr/bin/env bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p sta jq bc nix -I nixpkgs=../..
 
 # Benchmarks lib.fileset
 # Run:
