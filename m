From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.simpleOptions: test new function to simplify options declaration
Date: Tue, 30 May 2023 11:37:09 +0000
Message-ID: <234990.patch.70851ecaa6e2@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/70851ecaa6e2e3ab2e95a2cd413f70ac4d1e2f39
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                 | 7 +++----
 lib/tests/modules/simple-options.nix | 2 +-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 5e2427ddba89..77a1b672a01c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -399,17 +399,16 @@ checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 # simpleOptions helper
 checkConfigOutput '^"ATT"$'         config.ATT.test                     ./simple-options.nix
 checkConfigOutput '^"ATT-ATT"$'     config.ATT-ATT.foo.test             ./simple-options.nix '{ ATT-ATT.foo.test =          "ATT-ATT"; }'
-checkConfigOutput '^"ATT-LST"$'     config.ATT-LST.foo.0                ./simple-options.nix '{ ATT-LST.foo = [             "ATT-LST" ]; }'
-checkConfigOutput '^"ATT-OPT-TYP"$' config.ATT-OPT.foo.ATT-OPT-TYP      ./simple-options.nix '{ ATT-OPT.foo.ATT-OPT-TYP =   "ATT-OPT-TYP"; }'
+checkConfigOutput '^"ATT-LST"$'     config.ATT-LST.test.0               ./simple-options.nix '{ ATT-LST.test = [            "ATT-LST" ]; }'
+checkConfigOutput '^"ATT-OPT-TYP"$' config.ATT-OPT.test.ATT-OPT-TYP     ./simple-options.nix '{ ATT-OPT.test.ATT-OPT-TYP =  "ATT-OPT-TYP"; }'
 checkConfigOutput '^"LST"$'         config.LST.0                        ./simple-options.nix
 checkConfigOutput '^"LST-ATT"$'     config.LST-ATT.0.test               ./simple-options.nix '{ LST-ATT = [ { test =        "LST-ATT";} ]; }'
 checkConfigOutput '^"LST-LST"$'     config.LST-LST.0.0                  ./simple-options.nix '{ LST-LST = [ [               "LST-LST" ] ]; }'
 checkConfigOutput '^"LST-OPT-TYP"$' config.LST-OPT.0.LST-OPT-TYP        ./simple-options.nix '{ LST-OPT = [ { LST-OPT-TYP = "LST-OPT-TYP"; } ]; }'
 checkConfigOutput '^"OPT-ATT"$'     config.OPT.OPT-ATT.test             ./simple-options.nix
-checkConfigOutput '^"OPT-ATT"$'     config.OPT.OPT-ATT.test             ./simple-options.nix
 checkConfigOutput '^"OPT-LST"$'     config.OPT.OPT-LST.0                ./simple-options.nix
 checkConfigOutput '^"OPT-OPT-ATT"$' config.OPT.OPT-OPT.OPT-OPT-ATT.test ./simple-options.nix
-checkConfigOutput '^"OPT-OPT-LST"$' config.OPT.OPT-OPT.OPT-OPT-LST.0    ./simple-options.nix '{ OPT.OPT-OPT.OPT-OPT-LST = [ "OPT-OPT-LST" ]; }'
+checkConfigOutput '^"OPT-OPT-LST"$' config.OPT.OPT-OPT.OPT-OPT-LST.0    ./simple-options.nix
 checkConfigOutput '^"OPT-OPT-TYP"$' config.OPT.OPT-OPT.OPT-OPT-TYP      ./simple-options.nix
 checkConfigOutput '^"OPT-TYP"$'     config.OPT.OPT-TYP                  ./simple-options.nix
 checkConfigOutput '^"TYP"$'         config.TYP                          ./simple-options.nix
diff --git a/lib/tests/modules/simple-options.nix b/lib/tests/modules/simple-options.nix
index 9379aa2fe2bd..9e80593985e8 100644
--- a/lib/tests/modules/simple-options.nix
+++ b/lib/tests/modules/simple-options.nix
@@ -139,7 +139,7 @@ lib.simpleOptions {
   options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.attrsOf     = lib.types.str;
   options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.example     = {};
 
-  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.default     = [];
+  options.OPT.options.OPT-OPT.options.OPT-OPT-LST.default     = [ "OPT-OPT-LST" ];
   options.OPT.options.OPT-OPT.options.OPT-OPT-LST.description = "Third level list of strings str";
   options.OPT.options.OPT-OPT.options.OPT-OPT-LST.listOf      = lib.types.str;
   options.OPT.options.OPT-OPT.options.OPT-OPT-LST.example     = [];
