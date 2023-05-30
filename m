From: "hugosenari" <hugosenari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lib.simpleOptions: test new function to simplify options declaration
Date: Tue, 30 May 2023 11:37:08 +0000
Message-ID: <234990.patch.4a53001b75b1@nixpkgs.nixlore.dev>
In-Reply-To: <234990@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990/commits/4a53001b75b11f95e7df17c145bb9019e706caa4
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                 | 18 ++++++++++++++++++
 lib/tests/modules/simple-options.nix | 16 ++++++++--------
 2 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 7fdc3d3d81aa..5e2427ddba89 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -396,6 +396,24 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 
+# simpleOptions helper
+checkConfigOutput '^"ATT"$'         config.ATT.test                     ./simple-options.nix
+checkConfigOutput '^"ATT-ATT"$'     config.ATT-ATT.foo.test             ./simple-options.nix '{ ATT-ATT.foo.test =          "ATT-ATT"; }'
+checkConfigOutput '^"ATT-LST"$'     config.ATT-LST.foo.0                ./simple-options.nix '{ ATT-LST.foo = [             "ATT-LST" ]; }'
+checkConfigOutput '^"ATT-OPT-TYP"$' config.ATT-OPT.foo.ATT-OPT-TYP      ./simple-options.nix '{ ATT-OPT.foo.ATT-OPT-TYP =   "ATT-OPT-TYP"; }'
+checkConfigOutput '^"LST"$'         config.LST.0                        ./simple-options.nix
+checkConfigOutput '^"LST-ATT"$'     config.LST-ATT.0.test               ./simple-options.nix '{ LST-ATT = [ { test =        "LST-ATT";} ]; }'
+checkConfigOutput '^"LST-LST"$'     config.LST-LST.0.0                  ./simple-options.nix '{ LST-LST = [ [               "LST-LST" ] ]; }'
+checkConfigOutput '^"LST-OPT-TYP"$' config.LST-OPT.0.LST-OPT-TYP        ./simple-options.nix '{ LST-OPT = [ { LST-OPT-TYP = "LST-OPT-TYP"; } ]; }'
+checkConfigOutput '^"OPT-ATT"$'     config.OPT.OPT-ATT.test             ./simple-options.nix
+checkConfigOutput '^"OPT-ATT"$'     config.OPT.OPT-ATT.test             ./simple-options.nix
+checkConfigOutput '^"OPT-LST"$'     config.OPT.OPT-LST.0                ./simple-options.nix
+checkConfigOutput '^"OPT-OPT-ATT"$' config.OPT.OPT-OPT.OPT-OPT-ATT.test ./simple-options.nix
+checkConfigOutput '^"OPT-OPT-LST"$' config.OPT.OPT-OPT.OPT-OPT-LST.0    ./simple-options.nix '{ OPT.OPT-OPT.OPT-OPT-LST = [ "OPT-OPT-LST" ]; }'
+checkConfigOutput '^"OPT-OPT-TYP"$' config.OPT.OPT-OPT.OPT-OPT-TYP      ./simple-options.nix
+checkConfigOutput '^"OPT-TYP"$'     config.OPT.OPT-TYP                  ./simple-options.nix
+checkConfigOutput '^"TYP"$'         config.TYP                          ./simple-options.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/simple-options.nix b/lib/tests/modules/simple-options.nix
index 934610be7529..9379aa2fe2bd 100644
--- a/lib/tests/modules/simple-options.nix
+++ b/lib/tests/modules/simple-options.nix
@@ -28,16 +28,16 @@ lib.simpleOptions {
   # Basic cases
 
   options.ATT.attrsOf     = lib.types.str;
-  options.ATT.default     = {};
+  options.ATT.default     = { test = "ATT"; };
   options.ATT.description = "attrset of strings";
   options.ATT.example     = {};
 
-  options.LST.default     = [];
+  options.LST.default     = [ "LST" ];
   options.LST.description = "list of string";
   options.LST.example     = [];
   options.LST.listOf      = lib.types.str;
 
-  options.TYP.default     = "";
+  options.TYP.default     = "TYP";
   options.TYP.description = "string option example";
   options.TYP.example     = "some string";
   options.TYP.type        = lib.types.str;
@@ -110,17 +110,17 @@ lib.simpleOptions {
   options.OPT.example     = {};
   options.OPT.description = "options holder";
 
-  options.OPT.options.OPT-TYP.default     = "";
+  options.OPT.options.OPT-TYP.default     = "OPT-TYP";
   options.OPT.options.OPT-TYP.description = "second level str";
   options.OPT.options.OPT-TYP.type        = lib.types.str;
   options.OPT.options.OPT-TYP.example     = "some string";
 
-  options.OPT.options.OPT-ATT.default     = {};
+  options.OPT.options.OPT-ATT.default     = { test = "OPT-ATT"; };
   options.OPT.options.OPT-ATT.description = "second level attrset of strings";
   options.OPT.options.OPT-ATT.attrsOf     = lib.types.str;
   options.OPT.options.OPT-ATT.example     = {};
 
-  options.OPT.options.OPT-LST.default     = [];
+  options.OPT.options.OPT-LST.default     = [ "OPT-LST" ];
   options.OPT.options.OPT-LST.description = "second level list of strings";
   options.OPT.options.OPT-LST.listOf      = lib.types.str;
   options.OPT.options.OPT-LST.example     = [];
@@ -129,12 +129,12 @@ lib.simpleOptions {
   options.OPT.options.OPT-OPT.example     = {};
   options.OPT.options.OPT-OPT.description = "second level options holder";
 
-  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.default     = "";
+  options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.default     = "OPT-OPT-TYP";
   options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.description = "third level str";
   options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.type        = lib.types.str;
   options.OPT.options.OPT-OPT.options.OPT-OPT-TYP.example     = "some string";
 
-  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.default     = {};
+  options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.default     =  { test = "OPT-OPT-ATT"; };
   options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.description = "Third level hasmap of strings str";
   options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.attrsOf     = lib.types.str;
   options.OPT.options.OPT-OPT.options.OPT-OPT-ATT.example     = {};
