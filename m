From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.traceValSeq: Don't depSeq
Date: Sun, 10 Sep 2023 14:45:19 +0000
Message-ID: <254422.patch.4c1145112cf2@nixpkgs.nixlore.dev>
In-Reply-To: <254422@nixpkgs.nixlore.dev>
References: <254422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254422/commits/4c1145112cf25276574e37a2e01f33e458a5ccda
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows derivations to be traced without crashing the evaluation. 30
should be enough depth for pretty much everything. Going to deep (think
any very big number) will probably OOM any evaluation so @infinisil and
I came up with this value. Anyone still wanting to strictly evaluate
everything can use `deepSeq` manually.
---
 lib/debug.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 97e87acccf0e..173df04eecab 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -126,7 +126,7 @@ rec {
     # Function to apply
     f:
     # Value to trace
-    v: traceValFn f (builtins.deepSeq v v);
+    v: traceValSeqNFn f 30 v;
 
   /* A combination of `traceVal` and `traceSeq`. */
   traceValSeq = traceValSeqFn id;
