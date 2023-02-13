From: "Gabriel Volpe" <volpegabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix src value
Date: Mon, 13 Feb 2023 11:32:40 +0000
Message-ID: <216154.patch.eed132659295@nixpkgs.nixlore.dev>
In-Reply-To: <216154@nixpkgs.nixlore.dev>
References: <216154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216154/commits/eed132659295ddc06e81305f1644ecd68bab2ed1
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 13ba669bb4f2..8fcb696ac7f2 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -60,7 +60,7 @@ let
         buildGrammar {
           language = grammar.language or name;
           inherit version;
-          src = grammar.src or fetchGrammar grammar;
+          src = grammar.src or (fetchGrammar grammar);
           location = grammar.location or null;
         };
       grammars' = import ./grammars { inherit lib; } // extraGrammars;
