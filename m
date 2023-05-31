From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] lib/tests/triples.nix: add --silent to make invocation
Date: Wed, 31 May 2023 16:54:18 +0000
Message-ID: <235230.patch.dd58ed9d87eb@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/dd58ed9d87eb72d0dfc04aaab1050ccffe9ad5ba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/triples.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
index 5e0456301644..4f7a32cae53c 100644
--- a/lib/tests/triples.nix
+++ b/lib/tests/triples.nix
@@ -101,7 +101,7 @@ in {
       # each triple we want to test)
       + ''
         mkdir results
-        make -j$NIX_BUILD_CORES --no-builtin-rules --keep-going ${lib.concatStringsSep " " filtered-triples}
+        make --silent -j$NIX_BUILD_CORES --no-builtin-rules --keep-going ${lib.concatStringsSep " " filtered-triples}
       ''
 
       # And then dump all the results as a single JSON file.  This
