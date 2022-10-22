From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sat, 22 Oct 2022 09:22:11 +0000
Message-ID: <197185.patch.0bb8e949007c@nixpkgs.nixlore.dev>
In-Reply-To: <197185@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185/commits/0bb8e949007c292e179a2690f1837157376e6560
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some NPM packages provide multiple integrity hashes with different
algorithms. These are space separated, like below:

```
tar@^4:
  version "4.4.19"
  resolved "https://registry.yarnpkg.com/tar/-/tar-4.4.19.tgz#2e4d7263df26f2b914dee10c825ab132123742f3"
  integrity "sha1-Lk1yY98m8rkU3uEMglqxMhI3QvM= sha512-a20gEsvHnWe0ygBY8JbxoM4w3SJdhc7ZAuxkLqh+nvNQN2IOt0B5lLgM490X5Hl8FF0dl0tOf2ewFYAlIFgzVA=="
```

Currently, yarn2nix isn't able to handle these lockfile entries,
producing an error like `error: hash 'Lk1yY98m8rkU3uEMglqxMhI3QvM=
sha512' has wrong length for hash type 'sha1'`. This is because it isn't
aware that spaces could separate multiple hashes.

This commit uses the official Standard Subresource Integrity package
from npm to parse the integrity line, and pick the best available
algorithm. It also replaced many of the local yarn2nix entries with
sha512, even ones that don't include it in the lockfile. Not sure how
that happened, but it works in practice!

The addition of `ssri` may also reduce signs and symptoms of depression.
---
 .../yarn2nix/lib/generateNix.js               |  10 +-
 .../yarn2nix-moretea/yarn2nix/package.json    |   3 +-
 .../tools/yarn2nix-moretea/yarn2nix/yarn.lock |  19 +
 .../tools/yarn2nix-moretea/yarn2nix/yarn.nix  | 598 +++++++++---------
 4 files changed, 341 insertions(+), 289 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index e2bae7d3d6e3..4d724c2169e2 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -1,4 +1,5 @@
 const R = require('ramda')
+const ssri = require("ssri");
 
 const urlToName = require('./urlToName')
 const { execFileSync } = require('child_process')
@@ -103,7 +104,14 @@ function fetchLockedDep(builtinFetchGit) {
       return fetchgit(fileName, urlForGit, rev, branch || 'master', builtinFetchGit)
     }
 
-    const [algo, hash] = integrity ? integrity.split('-') : ['sha1', sha1OrRev]
+    // Pull out integrity hash, providing a default and using the "best" algorithm if there are multiple.
+    let algo = "sha1";
+    let hash = sha1OrRev;
+    if (integrity) {
+      const integrities = ssri.parse(integrity);
+      algo = integrities.pickAlgorithm();
+      hash = integrities[algo][0].hexDigest();
+    }
 
     return `    {
       name = "${fileName}";
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
index 5b85a68ca5c7..4d1f282b465d 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
@@ -21,7 +21,8 @@
     "@yarnpkg/lockfile": "^1.1.0",
     "deep-equal": "^1.0.1",
     "docopt": "^0.6.2",
-    "ramda": "^0.26.1"
+    "ramda": "^0.26.1",
+    "ssri": "^10.0.0"
   },
   "devDependencies": {
     "babel-eslint": "^10.0.1",
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
index 6e22aa4fe4f1..5140ca98044f 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock
@@ -2228,6 +2228,13 @@ minimist@^1.2.0, minimist@^1.2.5:
   resolved "https://registry.yarnpkg.com/minimist/-/minimist-1.2.5.tgz#67d66014b66a6a8aaa0c083c5fd58df4e4e97602"
   integrity sha512-FM9nNUYrRBAELZQT3xeZQ7fmMOBg6nWNmJKTcgsJeaLstP/UODVpGsr5OhXhhXg6f+qtJ8uiZ+PUxkDWcgIXLw==
 
+minipass@^3.1.1:
+  version "3.3.4"
+  resolved "https://registry.yarnpkg.com/minipass/-/minipass-3.3.4.tgz#ca99f95dd77c43c7a76bf51e6d200025eee0ffae"
+  integrity sha512-I9WPbWHCGu8W+6k1ZiGpPu0GkoKBeorkfKNuAFBNS1HNFJvke82sxvI5bzcCNpWPorkOO5QQ+zomzzwRxejXiw==
+  dependencies:
+    yallist "^4.0.0"
+
 mixin-deep@^1.2.0:
   version "1.3.2"
   resolved "https://registry.yarnpkg.com/mixin-deep/-/mixin-deep-1.3.2.tgz#1120b43dc359a785dce65b55b82e257ccf479566"
@@ -3136,6 +3143,13 @@ sprintf-js@~1.0.2:
   resolved "https://registry.yarnpkg.com/sprintf-js/-/sprintf-js-1.0.3.tgz#04e6926f662895354f3dd015203633b857297e2c"
   integrity sha1-BOaSb2YolTVPPdAVIDYzuFcpfiw=
 
+ssri@^10.0.0:
+  version "10.0.0"
+  resolved "https://registry.yarnpkg.com/ssri/-/ssri-10.0.0.tgz#1e34554cbbc4728f5290674264e21b64aaf27ca7"
+  integrity sha512-64ghGOpqW0k+jh7m5jndBGdVEoPikWwGQmBNN5ks6jyUSMymzHDTlnNHOvzp+6MmHOljr2MokUzvRksnTwG0Iw==
+  dependencies:
+    minipass "^3.1.1"
+
 staged-git-files@1.1.2:
   version "1.1.2"
   resolved "https://registry.yarnpkg.com/staged-git-files/-/staged-git-files-1.1.2.tgz#4326d33886dc9ecfa29a6193bf511ba90a46454b"
@@ -3545,6 +3559,11 @@ yallist@^2.1.2:
   resolved "https://registry.yarnpkg.com/yallist/-/yallist-2.1.2.tgz#1c11f9218f076089a47dd512f93c6699a6a81d52"
   integrity sha1-HBH5IY8HYImkfdUS+TxmmaaoHVI=
 
+yallist@^4.0.0:
+  version "4.0.0"
+  resolved "https://registry.yarnpkg.com/yallist/-/yallist-4.0.0.tgz#9bb92790d9c0effec63be73519e11a35019a3a72"
+  integrity sha512-3wdGidZyq5PB084XLES5TpOSRA3wjXAlIWMhum2kRcv/41Sn2emQ0dycQW4uZXLejwKvg6EsvbdlVL+FYEct7A==
+
 yargs-parser@^8.0.0:
   version "8.1.0"
   resolved "https://registry.yarnpkg.com/yargs-parser/-/yargs-parser-8.1.0.tgz#f1376a33b6629a5d063782944da732631e966950"
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
index 98c19af79fb5..643e62fd3b0c 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.nix
@@ -6,7 +6,7 @@
       path = fetchurl {
         name = "_babel_code_frame___code_frame_7.8.3.tgz";
         url  = "https://registry.yarnpkg.com/@babel/code-frame/-/code-frame-7.8.3.tgz";
-        sha1 = "33e25903d7481181534e12ec0a25f16b6fcf419e";
+        sha512 = "6bd831a66757b591089e40921d42432c76550606f5412d2386cb3870f3fddc45bbb3eb82e5b8a4113dadc04177295fbbac36e525c98dbd347b5497a3a9dd82da";
       };
     }
     {
@@ -14,7 +14,7 @@
       path = fetchurl {
         name = "_babel_generator___generator_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/generator/-/generator-7.9.6.tgz";
-        sha1 = "5408c82ac5de98cda0d77d8124e99fa1f2170a43";
+        sha512 = "fa1b7058a25b1f66cbef61d196e17ccee981c73b97d19654165dc92cdca852333f1e8f309d5a4f5cce9a533f1c7ca0ea43f87bcc7a8ab78c7326d794a2c724a9";
       };
     }
     {
@@ -22,7 +22,7 @@
       path = fetchurl {
         name = "_babel_helper_function_name___helper_function_name_7.9.5.tgz";
         url  = "https://registry.yarnpkg.com/@babel/helper-function-name/-/helper-function-name-7.9.5.tgz";
-        sha1 = "2b53820d35275120e1874a82e5aabe1376920a5c";
+        sha512 = "25571065e5cce7d09dd6a6a70d4c6ff5f809a6ddcd78a51aa81a9412f7e643e04238aab6c5481a5995b686bd1d91bc8981ecd8ba9944a21e649e6ae74baf1e7f";
       };
     }
     {
@@ -30,7 +30,7 @@
       path = fetchurl {
         name = "_babel_helper_get_function_arity___helper_get_function_arity_7.8.3.tgz";
         url  = "https://registry.yarnpkg.com/@babel/helper-get-function-arity/-/helper-get-function-arity-7.8.3.tgz";
-        sha1 = "b894b947bd004381ce63ea1db9f08547e920abd5";
+        sha512 = "1550d1f8677d88b8d4318d5fcc4d9247422e6894e847846408301155fb0104f48fe77184a921630fc80dcb1836e3a554c9cfc02d1c456802bcad51bb513ef144";
       };
     }
     {
@@ -38,7 +38,7 @@
       path = fetchurl {
         name = "_babel_helper_split_export_declaration___helper_split_export_declaration_7.8.3.tgz";
         url  = "https://registry.yarnpkg.com/@babel/helper-split-export-declaration/-/helper-split-export-declaration-7.8.3.tgz";
-        sha1 = "31a9f30070f91368a7182cf05f831781065fc7a9";
+        sha512 = "df1df239ec81856f39d61ae8cdeec49737647915d06106c521bee02cad56418b30d865836b2e60009370d6c589d1514feb3e49d7086a7971ff5827428d9bfa74";
       };
     }
     {
@@ -46,7 +46,7 @@
       path = fetchurl {
         name = "_babel_helper_validator_identifier___helper_validator_identifier_7.9.5.tgz";
         url  = "https://registry.yarnpkg.com/@babel/helper-validator-identifier/-/helper-validator-identifier-7.9.5.tgz";
-        sha1 = "90977a8e6fbf6b431a7dc31752eee233bf052d80";
+        sha512 = "ffc6ab2ca505abcf36c38b561a3f49633469025660896509f9db6d78d4c3aab441cfd220b9c93d467df292e043a14c21d933b8b5200996bc4350e5d692525ee2";
       };
     }
     {
@@ -54,7 +54,7 @@
       path = fetchurl {
         name = "_babel_highlight___highlight_7.9.0.tgz";
         url  = "https://registry.yarnpkg.com/@babel/highlight/-/highlight-7.9.0.tgz";
-        sha1 = "4e9b45ccb82b79607271b2979ad82c7b68163079";
+        sha512 = "94964f8a5c57ecea7736fff672f15d9e57a93d70f18b6f70c6d793e7b43deb9a1ce51f6ff3acedc748dfc55ad370193c0b691c3e49036b66784f766c3cf556b1";
       };
     }
     {
@@ -62,7 +62,7 @@
       path = fetchurl {
         name = "_babel_parser___parser_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/parser/-/parser-7.9.6.tgz";
-        sha1 = "3b1bbb30dabe600cd72db58720998376ff653bc7";
+        sha512 = "0287881099fcbedf9dffaf8f5c344f6a4b1886795b30889e8e2a0166fbcc42c3a35bf2582ba93fd1d2a7bef3f71212b919f3015833edaf146d7a059d01c76af5";
       };
     }
     {
@@ -70,7 +70,7 @@
       path = fetchurl {
         name = "_babel_runtime_corejs3___runtime_corejs3_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/runtime-corejs3/-/runtime-corejs3-7.9.6.tgz";
-        sha1 = "67aded13fffbbc2cb93247388cf84d77a4be9a71";
+        sha512 = "eada1601f6802d08eddca31941ce9f001a99c140c3b96cf3f9c01f3e1ab2127cf1bdd58e0248f03cdc6017cc659a8ece58bb128da2a3b2c92928744b68c02b38";
       };
     }
     {
@@ -78,7 +78,7 @@
       path = fetchurl {
         name = "_babel_runtime___runtime_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/runtime/-/runtime-7.9.6.tgz";
-        sha1 = "a9102eb5cadedf3f31d08a9ecf294af7827ea29f";
+        sha512 = "eb8005d716373809051ea39bf6ce23a60935326e6f0d9e0bdda707bc09a5fb9de73b55db5cbb83a1db15a4ee0e214b267a69541ccc4d75830d266b2f3b02ebbd";
       };
     }
     {
@@ -86,7 +86,7 @@
       path = fetchurl {
         name = "_babel_template___template_7.8.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/template/-/template-7.8.6.tgz";
-        sha1 = "86b22af15f828dfb086474f964dcc3e39c43ce2b";
+        sha512 = "cdb32c3cccbfbf43d6159121409eba6ea8e11fecf4260328056ba2917c9b806dc691dff7b79a10d51c365908674abb0e9ac2979d93b1d79b640b8a8e37ff893e";
       };
     }
     {
@@ -94,7 +94,7 @@
       path = fetchurl {
         name = "_babel_traverse___traverse_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/traverse/-/traverse-7.9.6.tgz";
-        sha1 = "5540d7577697bf619cc57b92aa0f1c231a94f442";
+        sha512 = "6f7ac01d28dbc72e95100be5c4cf0e57fd17e17ac6ef6ce8c667baab530ea1edaf7746c473e4f06b286e0b5f837e0aa1d50106fa98fb6ad42abd4a6b1c871cb2";
       };
     }
     {
@@ -102,7 +102,7 @@
       path = fetchurl {
         name = "_babel_types___types_7.9.6.tgz";
         url  = "https://registry.yarnpkg.com/@babel/types/-/types-7.9.6.tgz";
-        sha1 = "2c5502b427251e9de1bd2dff95add646d95cc9f7";
+        sha512 = "ab15f3bc13bffe33bd667a1ab0a175b89cc7776f8ce90d993c855f9c5a6cf0926f5f2d1905bc1b34e984e921886395ce63a775068e656fd77d449f27bf759278";
       };
     }
     {
@@ -110,7 +110,7 @@
       path = fetchurl {
         name = "_samverschueren_stream_to_observable___stream_to_observable_0.3.0.tgz";
         url  = "https://registry.yarnpkg.com/@samverschueren/stream-to-observable/-/stream-to-observable-0.3.0.tgz";
-        sha1 = "ecdf48d532c58ea477acfcab80348424f8d0662f";
+        sha512 = "308e17c7a2c7b3859e6f2be2e846eca60c806f80f643656d9c24356e53897282d2ea655af2534ddab908cb5095c5f4d4a68c886c24e45c44b5acb5f3b450f596";
       };
     }
     {
@@ -118,7 +118,7 @@
       path = fetchurl {
         name = "_yarnpkg_lockfile___lockfile_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/@yarnpkg/lockfile/-/lockfile-1.1.0.tgz";
-        sha1 = "e77a97fbd345b76d83245edcd17d393b1b41fb31";
+        sha512 = "1a94b0bf25ce70e3a557bd2f6e7ce38f87d6e715bf15d505ea7404b7510dcbb9b86427338b5fbf6ee5543c0aa619fab39ec391345cd432372d4c8a7c6bdb6e09";
       };
     }
     {
@@ -126,7 +126,7 @@
       path = fetchurl {
         name = "abbrev___abbrev_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/abbrev/-/abbrev-1.1.1.tgz";
-        sha1 = "f8f2c887ad10bf67f634f005b6987fed3179aac8";
+        sha512 = "9e77bdfc8890fe1cc8858ea97439db06dcfb0e33d32ab634d0fff3bcf4a6e69385925eb1b86ac69d79ff56d4cd35f36d01f67dff546d7a192ccd4f6a7138a2d1";
       };
     }
     {
@@ -142,7 +142,7 @@
       path = fetchurl {
         name = "acorn_jsx___acorn_jsx_5.2.0.tgz";
         url  = "https://registry.yarnpkg.com/acorn-jsx/-/acorn-jsx-5.2.0.tgz";
-        sha1 = "4c66069173d6fdd68ed85239fc256226182b2ebe";
+        sha512 = "1e2517ffe2b662992927e4b305f7e433f010d98134dd2d14d648d32d5a6825d85930e5b2f2abd754df4974baafd90b1a43a30f61022e366c03f333a2614a1f2d";
       };
     }
     {
@@ -158,7 +158,7 @@
       path = fetchurl {
         name = "acorn___acorn_5.7.4.tgz";
         url  = "https://registry.yarnpkg.com/acorn/-/acorn-5.7.4.tgz";
-        sha1 = "3e8d8a9947d0599a1796d10225d7432f4a4acf5e";
+        sha512 = "d43fbe546ec186bb6f42935b073a2f28d73514b186104fe819eedbf71266fd11473017946941a996e57d44b8d96b8ed815d3dc0c07a7118baaf6940f70c74b26";
       };
     }
     {
@@ -166,7 +166,7 @@
       path = fetchurl {
         name = "acorn___acorn_6.4.1.tgz";
         url  = "https://registry.yarnpkg.com/acorn/-/acorn-6.4.1.tgz";
-        sha1 = "531e58ba3f51b9dacb9a6646ca4debf5b14ca474";
+        sha512 = "65503d937dba370ae3dc28fd8e5877c0616eb42d99a2b9cf340459c2c358a9062037412c576779df0e5137f728eb93a19f8b14014b5bd6b49400e0fa5cdf6274";
       };
     }
     {
@@ -190,7 +190,7 @@
       path = fetchurl {
         name = "ajv___ajv_6.12.2.tgz";
         url  = "https://registry.yarnpkg.com/ajv/-/ajv-6.12.2.tgz";
-        sha1 = "c629c5eced17baf314437918d2da88c99d5958cd";
+        sha512 = "93e57e8738e6e6afccafc79fff563d8280a696c2b823a4a6ef8b5e7b21af164d57aceb1bb0a2e311daef9f2e36099f9af2c5db93c296a58fdb0f04be14b2f651";
       };
     }
     {
@@ -198,7 +198,7 @@
       path = fetchurl {
         name = "ansi_escapes___ansi_escapes_3.2.0.tgz";
         url  = "https://registry.yarnpkg.com/ansi-escapes/-/ansi-escapes-3.2.0.tgz";
-        sha1 = "8780b98ff9dbf5638152d1f1fe5c1d7b4442976b";
+        sha512 = "701869adee266be5344f5a0ce5f5e0ec3cb5270ef3cf0bfb96dfc6a02a6bfa10d02686272953cb2f8742bd210532642eace42f4abc13ed22ff0c0961048f7b45";
       };
     }
     {
@@ -222,7 +222,7 @@
       path = fetchurl {
         name = "ansi_regex___ansi_regex_4.1.0.tgz";
         url  = "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-4.1.0.tgz";
-        sha1 = "8b9f8f08cf1acb843756a839ca8c7e3168c51997";
+        sha512 = "d5aa5e3df5ccd54392ab0d28f48885028bd5cfd3394b50e0fb84eb0f07cc7b043aa7fae632e79beed5998d0d6bc782e8cb502b060828a86a5faaa748e2ba2776";
       };
     }
     {
@@ -238,7 +238,7 @@
       path = fetchurl {
         name = "ansi_styles___ansi_styles_3.2.1.tgz";
         url  = "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-3.2.1.tgz";
-        sha1 = "41fbb20243e50b12be0f04b8dedbf07520ce841d";
+        sha512 = "553d1923a91945d4e1f18c89c3748c6d89bfbbe36a7ec03112958ed0f7fdb2af3f7bde16c713a93cac7d151d459720ad3950cd390fbc9ed96a17189173eaf9a8";
       };
     }
     {
@@ -246,7 +246,7 @@
       path = fetchurl {
         name = "any_observable___any_observable_0.3.0.tgz";
         url  = "https://registry.yarnpkg.com/any-observable/-/any-observable-0.3.0.tgz";
-        sha1 = "af933475e5806a67d0d7df090dd5e8bef65d119b";
+        sha512 = "fc540cd440e44ec7fadd46f60ba3bb1ae6050ec497530b1a643bab5749e9e35a1cc2ad23b615006029a1057f5ff8ac25682808b96cabff85a55105017ca7d9a2";
       };
     }
     {
@@ -254,7 +254,7 @@
       path = fetchurl {
         name = "argparse___argparse_1.0.10.tgz";
         url  = "https://registry.yarnpkg.com/argparse/-/argparse-1.0.10.tgz";
-        sha1 = "bcd6791ea5ae09725e17e5ad988134cd40b3d911";
+        sha512 = "a39468cbab4d1b848bfc53a408037a4738e26a4652db944b605adc32db49a9b75df015ab9c0f9f1b3e7b88de4f6f4ea9bc11af979810d01e3c74996c957be84e";
       };
     }
     {
@@ -278,7 +278,7 @@
       path = fetchurl {
         name = "arr_flatten___arr_flatten_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/arr-flatten/-/arr-flatten-1.1.0.tgz";
-        sha1 = "36048bbff4e7b47e136644316c99669ea5ae91f1";
+        sha512 = "2f784a57947fa79a3cd51eced362069f0a439a4a7a13df365e1b5bbb049edcee2a3ad30c32da1d89c0120350a7cb653e6825dc3699a5fa6e1d3ecbec2778dab6";
       };
     }
     {
@@ -294,7 +294,7 @@
       path = fetchurl {
         name = "array_includes___array_includes_3.1.1.tgz";
         url  = "https://registry.yarnpkg.com/array-includes/-/array-includes-3.1.1.tgz";
-        sha1 = "cdd67e6852bdf9c1215460786732255ed2459348";
+        sha512 = "7365576821e5ef33ecbe9905b30e27c6f1627b87e1d6eafd6e9720b159088ea9f41ff5f0760fbb7efde7dabfe2b324bc1018f96f4e8cf641f266e22be0497a59";
       };
     }
     {
@@ -326,7 +326,7 @@
       path = fetchurl {
         name = "array.prototype.flat___array.prototype.flat_1.2.3.tgz";
         url  = "https://registry.yarnpkg.com/array.prototype.flat/-/array.prototype.flat-1.2.3.tgz";
-        sha1 = "0de82b426b0318dbfdb940089e38b043d37f6c7b";
+        sha512 = "801951655d154a67cf21e59fbaecb9e9764cbdb55f6c452739752fb7717f7945144b2ce580bc61117e18004a71340a204467a13d29df5f23ed632280864cd085";
       };
     }
     {
@@ -358,7 +358,7 @@
       path = fetchurl {
         name = "astral_regex___astral_regex_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/astral-regex/-/astral-regex-1.0.0.tgz";
-        sha1 = "6c8c3fb827dd43ee3918f27b82782ab7658a6fd9";
+        sha512 = "f91c9fea0dc12a845cee37e9eda77cb4ce13b4c89a5af6c5ff5fec41c64f9244bb6a0dc3e6730109ed947ce4ce36d024686d2d3b48a3dc2e4bc267f5122ca31e";
       };
     }
     {
@@ -366,7 +366,7 @@
       path = fetchurl {
         name = "atob___atob_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/atob/-/atob-2.1.2.tgz";
-        sha1 = "6d9517eb9e030d2436666651e86bd9f6f13533c9";
+        sha512 = "5a6eae92868e1898bfef7a7f725d86bcb8d323924cd64fced788ac0fbdd830bf12b6b1ffeff9511609a0f272026600f76d966f8f0086c6d30e0f7c16340bbc72";
       };
     }
     {
@@ -374,7 +374,7 @@
       path = fetchurl {
         name = "axobject_query___axobject_query_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/axobject-query/-/axobject-query-2.1.2.tgz";
-        sha1 = "2bdffc0371e643e5f03ba99065d5179b9ca79799";
+        sha512 = "202b77e199ab56df14427bcf97a4d5c834e49a15e6032013e09879ba07c6517e0c3ab67e53f658ebfb1dca5470dea18dafd51be4026c68778333334b7a145d39";
       };
     }
     {
@@ -390,7 +390,7 @@
       path = fetchurl {
         name = "babel_eslint___babel_eslint_10.1.0.tgz";
         url  = "https://registry.yarnpkg.com/babel-eslint/-/babel-eslint-10.1.0.tgz";
-        sha1 = "6968e568a910b78fb3779cdd8b6ac2f479943232";
+        sha512 = "89f59a4c743471efb8e3c098a29f0076b42206c1ab9c2f9b3207f2285762e84b0f2d30161be41fc8378ce8e1fe1665a72af12ae4d9c130bbe50543ca419a034a";
       };
     }
     {
@@ -414,7 +414,7 @@
       path = fetchurl {
         name = "base___base_0.11.2.tgz";
         url  = "https://registry.yarnpkg.com/base/-/base-0.11.2.tgz";
-        sha1 = "7bde5ced145b6d551a90db87f83c558b4eb48a8f";
+        sha512 = "e53e8fe313e0a69d180c5bd25b0119e0da04dda3384014170f39956eb6829058fccc733e99b6bc4b2a81e436d95b247b9981e8e98ec1750a373280389b44de42";
       };
     }
     {
@@ -430,7 +430,7 @@
       path = fetchurl {
         name = "brace_expansion___brace_expansion_1.1.11.tgz";
         url  = "https://registry.yarnpkg.com/brace-expansion/-/brace-expansion-1.1.11.tgz";
-        sha1 = "3c7fcbf529d87226f3d2f52b966ff5271eb441dd";
+        sha512 = "882b8f1c3160ac75fb1f6bc423fe71a73d3bcd21c1d344e9ba0aa1998b5598c3bae75f260ae44ca0e60595d101974835f3bb9fa3375a1e058a71815beb5a8688";
       };
     }
     {
@@ -438,7 +438,7 @@
       path = fetchurl {
         name = "braces___braces_2.3.2.tgz";
         url  = "https://registry.yarnpkg.com/braces/-/braces-2.3.2.tgz";
-        sha1 = "5979fd3f14cd531565e5fa2df1abfff1dfaee729";
+        sha512 = "68d75b9e3f4ff0f8dd5d4e326da58b2b6205de373f1280d86c2ec06b35bab68dd346c7d7c6c702f545ce07988388442b93221b5a9d922d075ae3e4006bb9dcdf";
       };
     }
     {
@@ -446,7 +446,7 @@
       path = fetchurl {
         name = "buffer_from___buffer_from_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/buffer-from/-/buffer-from-1.1.1.tgz";
-        sha1 = "32713bc028f75c02fdb710d7c7bcec1f2c6070ef";
+        sha512 = "3107171146c22ad128edb86a12ceb9eb41f27785daa2f6653bf93d57786355417fcf05bb28155d48ae2022dfdbcf04bd31b479aa86fe1798eeb19b1bd1840ad8";
       };
     }
     {
@@ -454,7 +454,7 @@
       path = fetchurl {
         name = "cache_base___cache_base_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/cache-base/-/cache-base-1.0.1.tgz";
-        sha1 = "0a7f46416831c8b662ee36fe4e7c59d76f666ab2";
+        sha512 = "00a71d4e71525804dde7f1823d1c6bd82870209f3909ecab1328d11e52b1439e9de1724c1b29b4b8088a9f4c5b2ce18e977fb24693938b8f38755084739014cd";
       };
     }
     {
@@ -502,7 +502,7 @@
       path = fetchurl {
         name = "callsites___callsites_3.1.0.tgz";
         url  = "https://registry.yarnpkg.com/callsites/-/callsites-3.1.0.tgz";
-        sha1 = "b3630abd8943432f54b3f0519238e33cd7df2f73";
+        sha512 = "3fc06302c5ef652f95203508d7584709012fef8613ebb6148b924914d588a8bdb7e6c0668d7e3eab1f4cbaf96ce62bf234435cb71e3ac502d0dda4ee13bb2c69";
       };
     }
     {
@@ -526,7 +526,7 @@
       path = fetchurl {
         name = "chalk___chalk_2.3.0.tgz";
         url  = "https://registry.yarnpkg.com/chalk/-/chalk-2.3.0.tgz";
-        sha1 = "b5ea48efc9c1793dccc9b4767c93914d3f2d52ba";
+        sha512 = "033e73251d8206e8daa76aea5c668929a3c7c89d08ad48a6bd8357fa7702cbc3c93f896d3864eb1d4228d3ded968bdb331e298a6209da83bd2eb376b4c5a24dd";
       };
     }
     {
@@ -542,7 +542,7 @@
       path = fetchurl {
         name = "chalk___chalk_2.4.2.tgz";
         url  = "https://registry.yarnpkg.com/chalk/-/chalk-2.4.2.tgz";
-        sha1 = "cd42541677a54333cf541a49108c1432b44c9424";
+        sha512 = "32d8be7fd96924d730178b5657cfcead34ed1758198be7fc16a97201da2eada95c156150585dbe3600874a18e409bf881412eaf5bb99c04d71724414e29792b9";
       };
     }
     {
@@ -558,7 +558,7 @@
       path = fetchurl {
         name = "chardet___chardet_0.7.0.tgz";
         url  = "https://registry.yarnpkg.com/chardet/-/chardet-0.7.0.tgz";
-        sha1 = "90094849f0937f2eedc2425d0d28a9e5f0cbad9e";
+        sha512 = "993f220dcae1d37a83191466a00da1981267c69965311fb4ff4aa5ce3a99112e8d762583719902340938acf159f50f39af6eee9e488d360f193a2c195c11f070";
       };
     }
     {
@@ -566,7 +566,7 @@
       path = fetchurl {
         name = "ci_info___ci_info_2.0.0.tgz";
         url  = "https://registry.yarnpkg.com/ci-info/-/ci-info-2.0.0.tgz";
-        sha1 = "67a9e964be31a51e15e5010d58e6f12834002f46";
+        sha512 = "e6d2bb12dad9d0df8e2c532d86da8e8f87c8d8979bf3c0b808064fbb6e4b0d55205c9d00dc9b383cc1aaae7d095355b4321d7f67cc19cd83f1a94ad77816e809";
       };
     }
     {
@@ -574,7 +574,7 @@
       path = fetchurl {
         name = "circular_json___circular_json_0.3.3.tgz";
         url  = "https://registry.yarnpkg.com/circular-json/-/circular-json-0.3.3.tgz";
-        sha1 = "815c99ea84f6809529d2f45791bdf82711352d66";
+        sha512 = "5192b7341c7631c6be6f92ec1bb6d8d7cde91d6b79635c6db383f73f3ec4353c0656724e5166d16f7a1c8ef5fb871f6dabfc9301d7255e6f6c677f2036e7a6e0";
       };
     }
     {
@@ -582,7 +582,7 @@
       path = fetchurl {
         name = "class_utils___class_utils_0.3.6.tgz";
         url  = "https://registry.yarnpkg.com/class-utils/-/class-utils-0.3.6.tgz";
-        sha1 = "f93369ae8b9a7ce02fd41faad0ca83033190c463";
+        sha512 = "a8e84f6bf163eece9363c1fc7ac1aee5036930c431cfbf61faeaf3acd60dea69fef419f194319fe5067e5de083b314a33eab12479e973993899a97aeae72cc7a";
       };
     }
     {
@@ -606,7 +606,7 @@
       path = fetchurl {
         name = "cli_width___cli_width_2.2.1.tgz";
         url  = "https://registry.yarnpkg.com/cli-width/-/cli-width-2.2.1.tgz";
-        sha1 = "b0433d0b4e9c847ef18868a4ef16fd5fc8271c48";
+        sha512 = "1913160f1a4e07a0e0936139528fb778406fb4e3a58a6326a5b1622ae2c59d0cd80dabed2c56372b9a276b8d6380dfd675166d1bbbadb954954cbe076d91c693";
       };
     }
     {
@@ -646,7 +646,7 @@
       path = fetchurl {
         name = "color_convert___color_convert_1.9.3.tgz";
         url  = "https://registry.yarnpkg.com/color-convert/-/color-convert-1.9.3.tgz";
-        sha1 = "bb71850690e1f136567de629d2d5471deda4c1e8";
+        sha512 = "41f014b5dfaf15d02d150702f020b262dd5f616c52a8088ad9c483eb30c1f0dddca6c10102f471a7dcce1a0e86fd21c7258013f3cfdacff22e0c600bb0d55b1a";
       };
     }
     {
@@ -662,7 +662,7 @@
       path = fetchurl {
         name = "commander___commander_2.20.3.tgz";
         url  = "https://registry.yarnpkg.com/commander/-/commander-2.20.3.tgz";
-        sha1 = "fd485e84c03eb4881c20722ba48035e8531aeb33";
+        sha512 = "1a956498cf2f176bd05248f62ef6660f7e49c5e24e2c2c09f5c524ba0ca4da7ba16efdfe989be92d862dfb4f9448cc44fa88fe7b2fe52449e1670ef9c7f38c71";
       };
     }
     {
@@ -670,7 +670,7 @@
       path = fetchurl {
         name = "common_tags___common_tags_1.8.0.tgz";
         url  = "https://registry.yarnpkg.com/common-tags/-/common-tags-1.8.0.tgz";
-        sha1 = "8e3153e542d4a39e9b10554434afaaf98956a937";
+        sha512 = "e8fea0d2e7ad1a95bfb1dc94cbf8904026c517491654c488552c98cfb6608dc821f26830f0f4330cd65ec99e4343680cecb06864f1e69e3cfcad4b619011b9b7";
       };
     }
     {
@@ -678,7 +678,7 @@
       path = fetchurl {
         name = "component_emitter___component_emitter_1.3.0.tgz";
         url  = "https://registry.yarnpkg.com/component-emitter/-/component-emitter-1.3.0.tgz";
-        sha1 = "16e4070fba8ae29b679f2215853ee181ab2eabc0";
+        sha512 = "45ddec7ba401fac3b54f0a998ec710aeeae910f21f3b4ff26274a29fa43fac3de63aeb47bd4ac202126e6f7afdd2e35bf9211206e134418a01f7461d7dab6c46";
       };
     }
     {
@@ -694,7 +694,7 @@
       path = fetchurl {
         name = "concat_stream___concat_stream_1.6.2.tgz";
         url  = "https://registry.yarnpkg.com/concat-stream/-/concat-stream-1.6.2.tgz";
-        sha1 = "904bdf194cd3122fc675c77fc4ac3d4ff0fd1a34";
+        sha512 = "dbb1c18212718e266d224dd872f9ffe246c993fd6e66e2457ee3c49ece8b684be9bc6d5fd214de6bc96296ba2eca8f6655cd8659d70467c38ba0699200396b0b";
       };
     }
     {
@@ -702,7 +702,7 @@
       path = fetchurl {
         name = "confusing_browser_globals___confusing_browser_globals_1.0.9.tgz";
         url  = "https://registry.yarnpkg.com/confusing-browser-globals/-/confusing-browser-globals-1.0.9.tgz";
-        sha1 = "72bc13b483c0276801681871d4898516f8f54fdd";
+        sha512 = "29b4b56348ccb723e02318ceed9ccc02e52900a32dd52cc22fd7ecacab17e9bd3324f4da4f44a248f99ec3055983d5003bcdc754894485917ce0b22367496603";
       };
     }
     {
@@ -726,7 +726,7 @@
       path = fetchurl {
         name = "core_js_pure___core_js_pure_3.6.5.tgz";
         url  = "https://registry.yarnpkg.com/core-js-pure/-/core-js-pure-3.6.5.tgz";
-        sha1 = "c79e75f5e38dbc85a662d91eea52b8256d53b813";
+        sha512 = "95a71d5ce8a6b220f443235ff410bf9b18af349ff26c11895d014acd17a4a755931e85545ac507127fb64fc189033cc88723ae5c0fa03b109537797ee4f2cf50";
       };
     }
     {
@@ -734,7 +734,7 @@
       path = fetchurl {
         name = "core_js___core_js_2.6.11.tgz";
         url  = "https://registry.yarnpkg.com/core-js/-/core-js-2.6.11.tgz";
-        sha1 = "38831469f9922bded8ee21c9dc46985e0399308c";
+        sha512 = "e708e7a5a4ffddd57e5c1e1ba2b12c9c06107219f4d174a04c058a0e412abfe2bc29ebe36f39a87caea17c9f536489698f6374c50a5acf2ecf891422587ab35a";
       };
     }
     {
@@ -750,7 +750,7 @@
       path = fetchurl {
         name = "cosmiconfig___cosmiconfig_5.2.1.tgz";
         url  = "https://registry.yarnpkg.com/cosmiconfig/-/cosmiconfig-5.2.1.tgz";
-        sha1 = "040f726809c591e77a17c0a3626ca45b4f168b1a";
+        sha512 = "1fae60b17a3548a8dff339ab27aede264f1a211295e5f7f60f8b8a6480594a16e1192a449ac40e3d6fd228c2988524eba91eee7f2e913faf6b3e881d68f87f90";
       };
     }
     {
@@ -766,7 +766,7 @@
       path = fetchurl {
         name = "cross_spawn___cross_spawn_6.0.5.tgz";
         url  = "https://registry.yarnpkg.com/cross-spawn/-/cross-spawn-6.0.5.tgz";
-        sha1 = "4a5ec7c64dfae22c3a14124dbacdee846d80cbc4";
+        sha512 = "79354bac14adedf8db0f2833f34e69327b2d22cd954c1364466d2ac5977e33b0395c377155158ee4cc460576618d8e1ca8b60b76dac6a917fc9813e6cf04a959";
       };
     }
     {
@@ -774,7 +774,7 @@
       path = fetchurl {
         name = "damerau_levenshtein___damerau_levenshtein_1.0.6.tgz";
         url  = "https://registry.yarnpkg.com/damerau-levenshtein/-/damerau-levenshtein-1.0.6.tgz";
-        sha1 = "143c1641cb3d85c60c32329e26899adea8701791";
+        sha512 = "255ae8cc87849678f74337d422df2d07c60c96e049a26e15c3da933e98c6610f5f6250770ffadbe8ea2b754c5fdf1785077e4b296b34c6a70ee54eb24af06dba";
       };
     }
     {
@@ -782,7 +782,7 @@
       path = fetchurl {
         name = "date_fns___date_fns_1.30.1.tgz";
         url  = "https://registry.yarnpkg.com/date-fns/-/date-fns-1.30.1.tgz";
-        sha1 = "2e71bf0b119153dbb4cc4e88d9ea5acfb50dc05c";
+        sha512 = "8414950af4a6582f90ca960e6f3c0639df70a9d0e93adfb4c25d0a6d4f91faeb99052d6337c56c0f5b2cde2ad00e49d18f936fc624c5ea88ff9c346737f51037";
       };
     }
     {
@@ -790,7 +790,7 @@
       path = fetchurl {
         name = "debug___debug_2.6.9.tgz";
         url  = "https://registry.yarnpkg.com/debug/-/debug-2.6.9.tgz";
-        sha1 = "5d128515df134ff327e90a4c93f4e077a536341f";
+        sha512 = "6c2ec496b7496899cf6c03fed44a2d62fa99b1bdde725e708ba05f8ba0494d470da30a7a72fb298348d7ce74532838e6fc4ec076014155e00f54c35c286b0730";
       };
     }
     {
@@ -798,7 +798,7 @@
       path = fetchurl {
         name = "debug___debug_3.2.6.tgz";
         url  = "https://registry.yarnpkg.com/debug/-/debug-3.2.6.tgz";
-        sha1 = "e83d17de16d8a7efb7717edbe5fb10135eee629b";
+        sha512 = "99e97e8dfee7aed125e4f9f5431e3acc0457283a416efcdecec7bba7b2ea20d99da0893c3d83f94b249ac44998bfa4d9d09c84280d61b0221de832218084ed59";
       };
     }
     {
@@ -806,7 +806,7 @@
       path = fetchurl {
         name = "debug___debug_4.1.1.tgz";
         url  = "https://registry.yarnpkg.com/debug/-/debug-4.1.1.tgz";
-        sha1 = "3b72260255109c6b589cee050f1d516139664791";
+        sha512 = "a58008cde468f09e8a3c4689d1558e8793f391bc3f45eb6ecde84633b411457e617b87cf1f1dab74a301db9e9e8490a45fe5d1426d7a7992ea2cd4bc45265767";
       };
     }
     {
@@ -838,7 +838,7 @@
       path = fetchurl {
         name = "deep_equal___deep_equal_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/deep-equal/-/deep-equal-1.1.1.tgz";
-        sha1 = "b5c98c942ceffaf7cb051e24e1434a25a2e6076a";
+        sha512 = "c9df5ce40762a95711f898dcc1441bf4392125cf2780daf431a844046bc3889c3ca6e59a6f6c99961fa791ab0e9d93fe1064c03faad1a76273261259cef345f2";
       };
     }
     {
@@ -854,7 +854,7 @@
       path = fetchurl {
         name = "define_properties___define_properties_1.1.3.tgz";
         url  = "https://registry.yarnpkg.com/define-properties/-/define-properties-1.1.3.tgz";
-        sha1 = "cf88da6cbee26fe6db7094f61d870cbd84cee9f1";
+        sha512 = "dcca9f60a8f694bcdd3127fc648644fd5f99bb2f81803e9fd7ae1ef0adb0edd827a4a02b0437ab198a4ce3a21861c8e791d3cd3233e4f40e95141f3edd22a55d";
       };
     }
     {
@@ -878,7 +878,7 @@
       path = fetchurl {
         name = "define_property___define_property_2.0.2.tgz";
         url  = "https://registry.yarnpkg.com/define-property/-/define-property-2.0.2.tgz";
-        sha1 = "d459689e8d654ba77e02a817f8710d702cb16e9d";
+        sha512 = "8f02b6515e1c9cfa5b706efe55101129364f516a30c1703c6f31f934feae774a1e031c983ee1995000bb84cba0a42773e01792665d8397d93ae821c9ff8e9961";
       };
     }
     {
@@ -894,7 +894,7 @@
       path = fetchurl {
         name = "dlv___dlv_1.1.3.tgz";
         url  = "https://registry.yarnpkg.com/dlv/-/dlv-1.1.3.tgz";
-        sha1 = "5c198a8a11453596e751494d49874bc7732f2e79";
+        sha512 = "f87972b728e53ca9c81bc5ee446f16be604ff31b3c3fbd72f9228a4ba6575a81202ee78fc6d0e8504887ed691d78f5ab439241a44e9aa15a9f65f2544248d7c0";
       };
     }
     {
@@ -918,7 +918,7 @@
       path = fetchurl {
         name = "doctrine___doctrine_2.1.0.tgz";
         url  = "https://registry.yarnpkg.com/doctrine/-/doctrine-2.1.0.tgz";
-        sha1 = "5cd01fc101621b42c4cd7f5d1a66243716d3f39d";
+        sha512 = "df999292ee195cad2f7c2b87103030b79e5d8368cd6a31d9d6876f17ef124abf3612c658e109977ee5aca3ca0477ccd185539b48dd7c68cd028d2768057ef323";
       };
     }
     {
@@ -926,7 +926,7 @@
       path = fetchurl {
         name = "doctrine___doctrine_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/doctrine/-/doctrine-3.0.0.tgz";
-        sha1 = "addebead72a6574db783639dc87a121773973961";
+        sha512 = "c92f90e62de105fec6064778286f1aede04d3563462d3684c306165228c860cef3ae56033340455c78e33d6956675460ed469d7597880e68bd8c5dc79aa890db";
       };
     }
     {
@@ -942,7 +942,7 @@
       path = fetchurl {
         name = "emoji_regex___emoji_regex_7.0.3.tgz";
         url  = "https://registry.yarnpkg.com/emoji-regex/-/emoji-regex-7.0.3.tgz";
-        sha1 = "933a04052860c85e83c122479c4748a8e4c72156";
+        sha512 = "0b004b444210ecbbd8141d16c91bf086ae4de6a3e173a3cc8c3e9b620805948e58c83825fb4bf1ab95476cc385a8b83b85f5b39aef13e59d50a1f8664c8848b4";
       };
     }
     {
@@ -950,7 +950,7 @@
       path = fetchurl {
         name = "end_of_stream___end_of_stream_1.4.4.tgz";
         url  = "https://registry.yarnpkg.com/end-of-stream/-/end-of-stream-1.4.4.tgz";
-        sha1 = "5ae64a5f45057baf3626ec14da0ca5e4b2431eb0";
+        sha512 = "faec358a720754f428695b87cd1c97776d6270cf9c9ede02cc3e6b5be342d708ce5124ceb3e4deec53afec084deef4bdc7fa08ca12cfe4f4751fea614001eee5";
       };
     }
     {
@@ -958,7 +958,7 @@
       path = fetchurl {
         name = "error_ex___error_ex_1.3.2.tgz";
         url  = "https://registry.yarnpkg.com/error-ex/-/error-ex-1.3.2.tgz";
-        sha1 = "b4ac40648107fdcdcfae242f428bea8a14d4f1bf";
+        sha512 = "edd147366a9e15212dd9906c0ab8a8aca9e7dd9da98fe7ddf64988e90a16c38fff0cbfa270405f73453ba890a2b2aad3b0a4e3c387cd172da95bd3aa4ad0fce2";
       };
     }
     {
@@ -966,7 +966,7 @@
       path = fetchurl {
         name = "es_abstract___es_abstract_1.17.5.tgz";
         url  = "https://registry.yarnpkg.com/es-abstract/-/es-abstract-1.17.5.tgz";
-        sha1 = "d8c9d1d66c8981fb9200e2251d799eee92774ae9";
+        sha512 = "051f5abb30dbc92c4e71fa20d2d2c4096f25dbc7911a90e95370e6dc7a78abf37e56d2d39b28f8114374f3c5d95900d6fe1ce3eac6110d778e16c6803832afa6";
       };
     }
     {
@@ -974,7 +974,7 @@
       path = fetchurl {
         name = "es_to_primitive___es_to_primitive_1.2.1.tgz";
         url  = "https://registry.yarnpkg.com/es-to-primitive/-/es-to-primitive-1.2.1.tgz";
-        sha1 = "e55cd4c9cdc188bcefb03b366c736323fc5c898a";
+        sha512 = "4023a5960649b5a528f6689805c2c285351a1cd8c91773d8b35562743ec0c22123d6463129e41372d2c07b300e1f964a447d20d8880f9fa2b0078213f22469bc";
       };
     }
     {
@@ -990,7 +990,7 @@
       path = fetchurl {
         name = "eslint_config_airbnb_base___eslint_config_airbnb_base_13.2.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-config-airbnb-base/-/eslint-config-airbnb-base-13.2.0.tgz";
-        sha1 = "f6ea81459ff4dec2dda200c35f1d8f7419d57943";
+        sha512 = "d6683fedea01e0051e0745f573f868e2f6f681890d1fc4ebaff120093fda1a62a1846f85eaf179b3cfa244195603314802987121da7761f10a8049747fd5e0fb";
       };
     }
     {
@@ -998,7 +998,7 @@
       path = fetchurl {
         name = "eslint_config_airbnb___eslint_config_airbnb_17.1.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint-config-airbnb/-/eslint-config-airbnb-17.1.1.tgz";
-        sha1 = "2272e0b86bb1e2b138cdf88d07a3b6f4cda3d626";
+        sha512 = "c42bbfffc6bf696a9a80a963b7ed7fa8033ad8161978dab4e0799d7af1b9c94196a636b423fc61a9de8674b45c879a1eb44185889027bed1ae4c401eb1ee7742";
       };
     }
     {
@@ -1006,7 +1006,7 @@
       path = fetchurl {
         name = "eslint_config_prettier___eslint_config_prettier_3.6.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-config-prettier/-/eslint-config-prettier-3.6.0.tgz";
-        sha1 = "8ca3ffac4bd6eeef623a0651f9d754900e3ec217";
+        sha512 = "8b1278537b932d7c09b6ce2b992556fe53178e51b00a28e10491e4f2256a28a4a27de234aa01447d697c2fade2b1f73c39dec488100b17a057de328b96e7ff8d";
       };
     }
     {
@@ -1014,7 +1014,7 @@
       path = fetchurl {
         name = "eslint_config_standard___eslint_config_standard_12.0.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-config-standard/-/eslint-config-standard-12.0.0.tgz";
-        sha1 = "638b4c65db0bd5a41319f96bba1f15ddad2107d9";
+        sha512 = "08e533f059d786a162b588f80d3a87ce276320bfede26ba6199b68e5cec3ac1a6f5a889ef929f73f8b0b1335067988511255ae1447fc2b54b511fbc3d6f8b109";
       };
     }
     {
@@ -1022,7 +1022,7 @@
       path = fetchurl {
         name = "eslint_import_resolver_node___eslint_import_resolver_node_0.3.3.tgz";
         url  = "https://registry.yarnpkg.com/eslint-import-resolver-node/-/eslint-import-resolver-node-0.3.3.tgz";
-        sha1 = "dbaa52b6b2816b50bc6711af75422de808e98404";
+        sha512 = "6fc72b2c3a343394527b9606f0fbb60d8063ef5b5207a3af5e47f3c1b254db0ef2f0fe3fca8d0cc85f23536e8812e12e1c5d8ae7f81c0091372e1406a8105b56";
       };
     }
     {
@@ -1030,7 +1030,7 @@
       path = fetchurl {
         name = "eslint_module_utils___eslint_module_utils_2.6.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-module-utils/-/eslint-module-utils-2.6.0.tgz";
-        sha1 = "579ebd094f56af7797d19c9866c9c9486629bfa6";
+        sha512 = "ea3f71c5e81ba9ef3f91963c718a5ca74c616cad04809960de0f6689bdff9a22da131baec1cde7e5411f4a753a85631b4f4140615bc36cbf51ad182951e408bc";
       };
     }
     {
@@ -1038,7 +1038,7 @@
       path = fetchurl {
         name = "eslint_plugin_es___eslint_plugin_es_1.4.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-es/-/eslint-plugin-es-1.4.1.tgz";
-        sha1 = "12acae0f4953e76ba444bfd1b2271081ac620998";
+        sha512 = "e5f6bf811db247737141ff945e478b78ff0504197ab5281dac0cf5f9c17ce2fd4530ce2dc06c10a2a4e79fe43114b70f3ab178a5d28424a0c1feaf46a3226b08";
       };
     }
     {
@@ -1046,7 +1046,7 @@
       path = fetchurl {
         name = "eslint_plugin_import___eslint_plugin_import_2.20.2.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-import/-/eslint-plugin-import-2.20.2.tgz";
-        sha1 = "91fc3807ce08be4837141272c8b99073906e588d";
+        sha512 = "14e6e276aa57ad1f0e9c287888db31cbe5800b3b492d700704ee612bbf53d4773becf810664c83180e4083dc40bd1a6096f2cdc611ffcd2999ef4fe9677d5d1e";
       };
     }
     {
@@ -1054,7 +1054,7 @@
       path = fetchurl {
         name = "eslint_plugin_jsx_a11y___eslint_plugin_jsx_a11y_6.2.3.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-jsx-a11y/-/eslint-plugin-jsx-a11y-6.2.3.tgz";
-        sha1 = "b872a09d5de51af70a97db1eea7dc933043708aa";
+        sha512 = "09ac337c6b7dc3cdedcae55e927d060cf53dcad62dc72c72159dda49644e9a7451150153d8188f25dee3bd17733438baa0b59a4b66ac31e61234c8d64d5e1e36";
       };
     }
     {
@@ -1062,7 +1062,7 @@
       path = fetchurl {
         name = "eslint_plugin_node___eslint_plugin_node_8.0.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-node/-/eslint-plugin-node-8.0.1.tgz";
-        sha1 = "55ae3560022863d141fa7a11799532340a685964";
+        sha512 = "6633a36e3122ea377cdab22915281a82fe021d6cc6f71b10015a7564f9614679d8c5c4e010d51506f8589a443b1af4f54058a3512a3af516a23892a132eea2f3";
       };
     }
     {
@@ -1070,7 +1070,7 @@
       path = fetchurl {
         name = "eslint_plugin_promise___eslint_plugin_promise_4.2.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-promise/-/eslint-plugin-promise-4.2.1.tgz";
-        sha1 = "845fd8b2260ad8f82564c1222fce44ad71d9418a";
+        sha512 = "568334f6f4fb6df03b0feba9b7e1637813b9787209401516922d5a3ef07ebdb3621d2dfea062091887b206d2904cc13a50f5d7cb7bd5d3b38bd6d1dddc036e0f";
       };
     }
     {
@@ -1078,7 +1078,7 @@
       path = fetchurl {
         name = "eslint_plugin_react___eslint_plugin_react_7.20.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-react/-/eslint-plugin-react-7.20.0.tgz";
-        sha1 = "f98712f0a5e57dfd3e5542ef0604b8739cd47be3";
+        sha512 = "aea7b569b774bf132399b3e7828e0d698c53711dd8e07ae673f8e0e13fac633eb7caa966251927a4441f99663e78358fb8c9a2c7a89420afa6bf4cc4c6378b80";
       };
     }
     {
@@ -1086,7 +1086,7 @@
       path = fetchurl {
         name = "eslint_plugin_standard___eslint_plugin_standard_4.0.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint-plugin-standard/-/eslint-plugin-standard-4.0.1.tgz";
-        sha1 = "ff0519f7ffaff114f76d1bd7c3996eef0f6e20b4";
+        sha512 = "bff2819dfc9a38c3e665cfdd99cea8cce756a9e906a7b6c11aae232c079c11f3c699f2a2592e2c03cb02d0baa257dc39aa65c0b57567e0cde9d634b2858f3949";
       };
     }
     {
@@ -1094,7 +1094,7 @@
       path = fetchurl {
         name = "eslint_scope___eslint_scope_3.7.3.tgz";
         url  = "https://registry.yarnpkg.com/eslint-scope/-/eslint-scope-3.7.3.tgz";
-        sha1 = "bb507200d3d17f60247636160b4826284b108535";
+        sha512 = "5be0744af17881a9b209399473eb884cf634f7cf625d57cabe1c2d989a1c4da62873fde48441e6126bdf63f1a7f4703d555ef98eb4040ac1e2ce4370d5bebc14";
       };
     }
     {
@@ -1102,7 +1102,7 @@
       path = fetchurl {
         name = "eslint_scope___eslint_scope_4.0.3.tgz";
         url  = "https://registry.yarnpkg.com/eslint-scope/-/eslint-scope-4.0.3.tgz";
-        sha1 = "ca03833310f6889a3264781aa82e63eb9cfe7848";
+        sha512 = "a7b56eb4daf53bf42bc72b0ca37138e458d80d3797072d224e5b4f14d4aa28021f8c34970bee1d8fea9fcae0fc6df017ad6ff2ea55b73bbe9569834f29fa4aae";
       };
     }
     {
@@ -1110,7 +1110,7 @@
       path = fetchurl {
         name = "eslint_utils___eslint_utils_1.4.3.tgz";
         url  = "https://registry.yarnpkg.com/eslint-utils/-/eslint-utils-1.4.3.tgz";
-        sha1 = "74fec7c54d0776b6f67e0251040b5806564e981f";
+        sha512 = "7db04de56db1758e392ae9465e62c76777371477d56262a0d08ac02863a44ffe3ae0f42cc7651e2337f3d51984722f8a2e6d5b05a03364087cfbf13e5c0799f1";
       };
     }
     {
@@ -1118,7 +1118,7 @@
       path = fetchurl {
         name = "eslint_visitor_keys___eslint_visitor_keys_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint-visitor-keys/-/eslint-visitor-keys-1.1.0.tgz";
-        sha1 = "e2a82cea84ff246ad6fb57f9bde5b46621459ec2";
+        sha512 = "f32f588ed335241254fc0f4a73e49b68e578cb6f6c4967240703076be146b558f980dfec6e72837fac49525fbc83b1408a3f4b55a3fc0b6e035221ff7ffd99f4";
       };
     }
     {
@@ -1126,7 +1126,7 @@
       path = fetchurl {
         name = "eslint___eslint_4.19.1.tgz";
         url  = "https://registry.yarnpkg.com/eslint/-/eslint-4.19.1.tgz";
-        sha1 = "32d1d653e1d90408854bfb296f076ec7e186a300";
+        sha512 = "6d3dffd71d446d907ba61cd8bbbbc2af5bf738dbb30ed5fc5a3b8cf5cd226317be72afa9c1c284a108e5ef37774690ba60e2e09d2cb7713379f0cda37283c321";
       };
     }
     {
@@ -1134,7 +1134,7 @@
       path = fetchurl {
         name = "eslint___eslint_5.16.0.tgz";
         url  = "https://registry.yarnpkg.com/eslint/-/eslint-5.16.0.tgz";
-        sha1 = "a1e3ac1aae4a3fbd8296fcf8f7ab7314cbb6abea";
+        sha512 = "4b7473d758bb73c000e493efef1007f9d3b2abf0aefd55c78875c13ce53593f240339757a903eddea72b8691d2a2b5e6ae9bb683482420155702a0a9cdfa1922";
       };
     }
     {
@@ -1142,7 +1142,7 @@
       path = fetchurl {
         name = "espree___espree_3.5.4.tgz";
         url  = "https://registry.yarnpkg.com/espree/-/espree-3.5.4.tgz";
-        sha1 = "b0f447187c8a8bed944b815a660bddf5deb5d1a7";
+        sha512 = "c80708431b6632207f8cbdf6773129d9e9c17a276c07bc563cb362c3720892955db353fe87ba85f58c09ab5c94373a7638a5e0029aece05eb58a1eba52ca03d4";
       };
     }
     {
@@ -1150,7 +1150,7 @@
       path = fetchurl {
         name = "espree___espree_5.0.1.tgz";
         url  = "https://registry.yarnpkg.com/espree/-/espree-5.0.1.tgz";
-        sha1 = "5d6526fa4fc7f0788a5cf75b15f30323e2f81f7a";
+        sha512 = "a960197168785c4fd1c332c97a37dca1fb1c80c73d09a991e939f5f97457373aef51249b8808c6388fdf820ced8c88bbcbd54b3ea9c808c20f886cabf09699d0";
       };
     }
     {
@@ -1158,7 +1158,7 @@
       path = fetchurl {
         name = "esprima___esprima_4.0.1.tgz";
         url  = "https://registry.yarnpkg.com/esprima/-/esprima-4.0.1.tgz";
-        sha1 = "13b04cdb3e6c5d19df91ab6987a8695619b0aa71";
+        sha512 = "786b85170ed4a5d6be838a7e407be75b44724d7fd255e2410ccfe00ad30044ed1c2ee4f61dc10a9d33ef86357a6867aaac207fb1b368a742acce6d23b1a594e0";
       };
     }
     {
@@ -1166,7 +1166,7 @@
       path = fetchurl {
         name = "esquery___esquery_1.3.1.tgz";
         url  = "https://registry.yarnpkg.com/esquery/-/esquery-1.3.1.tgz";
-        sha1 = "b78b5828aa8e214e29fb74c4d5b752e1c033da57";
+        sha512 = "a25a6fb7d406d2f9e250166ca5544dea5c01ee1399a1346d4fe8f347eb52e1f7d8c769b36f0fb3d1708e938e1a68b60a029357e67326f84f8fea8db98a9fc31d";
       };
     }
     {
@@ -1174,7 +1174,7 @@
       path = fetchurl {
         name = "esrecurse___esrecurse_4.2.1.tgz";
         url  = "https://registry.yarnpkg.com/esrecurse/-/esrecurse-4.2.1.tgz";
-        sha1 = "007a3b9fdbc2b3bb87e4879ea19c92fdbd3942cf";
+        sha512 = "eb844107ef9f20e0173f0dcff5ccbcf6a7cc96f6445d992aa89923aaa5c8bf33f97b34598d6fa53d68f0df9517ff712150f1586e0e44478258803c38d34eff0d";
       };
     }
     {
@@ -1182,7 +1182,7 @@
       path = fetchurl {
         name = "estraverse___estraverse_4.3.0.tgz";
         url  = "https://registry.yarnpkg.com/estraverse/-/estraverse-4.3.0.tgz";
-        sha1 = "398ad3f3c5a24948be7725e83d11a7de28cdbd1d";
+        sha512 = "dfd9e729f7d6cfcc4dd4153fd9cefd9fd9c1f470f3a349e2614ab1eb1caa527ca8027432c96a4e4dd6447a209c87c041bb9d79b78c29f599a055f5619fd101a7";
       };
     }
     {
@@ -1190,7 +1190,7 @@
       path = fetchurl {
         name = "estraverse___estraverse_5.1.0.tgz";
         url  = "https://registry.yarnpkg.com/estraverse/-/estraverse-5.1.0.tgz";
-        sha1 = "374309d39fd935ae500e7b92e8a6b4c720e59642";
+        sha512 = "172a215caf91d2f13ecb59c72e804ced94f2a91a6a02585d64709621612f8852e2181f1bd381fa6d0b3c1be5d3b6169cbd3f15bb0bed7a23fb4494b132cf1413";
       };
     }
     {
@@ -1198,7 +1198,7 @@
       path = fetchurl {
         name = "esutils___esutils_2.0.3.tgz";
         url  = "https://registry.yarnpkg.com/esutils/-/esutils-2.0.3.tgz";
-        sha1 = "74d2eb4de0b8da1293711910d50775b9b710ef64";
+        sha512 = "915b1ca97938382a7af126747648042958baffc8a3df4d0a0564c9ab7d8ffdd61e5934b02b8d56c93c5a94dd5e46603967d514fcb5fd0fb1564a657d480631ea";
       };
     }
     {
@@ -1214,7 +1214,7 @@
       path = fetchurl {
         name = "execa___execa_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/execa/-/execa-1.0.0.tgz";
-        sha1 = "c6236a5bb4df6d6f15e88e7f017798216749ddd8";
+        sha512 = "69d6f1732595e3aaa21f2bd2a79d132add39b41e2d2b71dc985eff9f17c07619e8c7cdec7930dbc276aa28ee2c5d1cbbae81c0205a893ff470fc0b846d7eb52c";
       };
     }
     {
@@ -1246,7 +1246,7 @@
       path = fetchurl {
         name = "external_editor___external_editor_2.2.0.tgz";
         url  = "https://registry.yarnpkg.com/external-editor/-/external-editor-2.2.0.tgz";
-        sha1 = "045511cfd8d133f3846673d1047c154e214ad3d5";
+        sha512 = "6d29fa82f1b12adf9befee93284bf567270795e03b6878511f202a272a79a5b505b9860d233a599d00e4ec0b18724c967449d37809dacb4682cb6695ea24e4f4";
       };
     }
     {
@@ -1254,7 +1254,7 @@
       path = fetchurl {
         name = "external_editor___external_editor_3.1.0.tgz";
         url  = "https://registry.yarnpkg.com/external-editor/-/external-editor-3.1.0.tgz";
-        sha1 = "cb03f740befae03ea4d283caed2741a83f335495";
+        sha512 = "84c438097d69d62ce6b8b63266a2cc3bfa86370d74c12bfd40308f7f35dfc85ace682492a117ea13529fd6ce5a9fae89e49642eb635ec06fa62b8f63382b507b";
       };
     }
     {
@@ -1262,7 +1262,7 @@
       path = fetchurl {
         name = "extglob___extglob_2.0.4.tgz";
         url  = "https://registry.yarnpkg.com/extglob/-/extglob-2.0.4.tgz";
-        sha1 = "ad00fe4dc612a9232e8718711dc5cb5ab0285543";
+        sha512 = "3666fa4179042ecb81af6e02252922968e941c781b7a42b95226607c4e941c3dc46f6ed80baa03f9b85c4feb49e9c97c766b20750c675a572bcbc92c04804ba7";
       };
     }
     {
@@ -1278,7 +1278,7 @@
       path = fetchurl {
         name = "fast_deep_equal___fast_deep_equal_3.1.1.tgz";
         url  = "https://registry.yarnpkg.com/fast-deep-equal/-/fast-deep-equal-3.1.1.tgz";
-        sha1 = "545145077c501491e33b15ec408c294376e94ae4";
+        sha512 = "f1411ae7c4032dab8335fa5bad7e7943d8eb1874e1c3664c74e932e46975083b557890cf56b1b8271c7537c8f0da091669f7f9514b97d4a25dfbdcc67b607e64";
       };
     }
     {
@@ -1286,7 +1286,7 @@
       path = fetchurl {
         name = "fast_json_stable_stringify___fast_json_stable_stringify_2.1.0.tgz";
         url  = "https://registry.yarnpkg.com/fast-json-stable-stringify/-/fast-json-stable-stringify-2.1.0.tgz";
-        sha1 = "874bf69c6f404c2b5d99c481341399fd55892633";
+        sha512 = "96177fc05f8b93df076684c2b6556b687b5f8795d88a32236a55dc93bb1a52db9a9d20f22ccc671e149710326a1f10fb9ac47c0f4b829aa964c23095f31bf01f";
       };
     }
     {
@@ -1326,7 +1326,7 @@
       path = fetchurl {
         name = "file_entry_cache___file_entry_cache_5.0.1.tgz";
         url  = "https://registry.yarnpkg.com/file-entry-cache/-/file-entry-cache-5.0.1.tgz";
-        sha1 = "ca0f6efa6dd3d561333fb14515065c2fafdf439c";
+        sha512 = "6c2836f6272db8168a530c00acae28b826aa0e02d9732b0214b98cfd89ff143a2a9dd87ff6f36e41f5d10ef4ee5ca2f17c3fc9b594062854fc30670904aeb8e2";
       };
     }
     {
@@ -1350,7 +1350,7 @@
       path = fetchurl {
         name = "find_up___find_up_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/find-up/-/find-up-3.0.0.tgz";
-        sha1 = "49169f1d7993430646da61ecc5ae355c21c97b73";
+        sha512 = "d720fa4662c8d5705fc6e82f391c25724e9fef9b582fe891d23ab0b0eacec4c672198a94b83849d25e005dd3b5897fc54ecf5c040304935816484c759126f296";
       };
     }
     {
@@ -1358,7 +1358,7 @@
       path = fetchurl {
         name = "flat_cache___flat_cache_1.3.4.tgz";
         url  = "https://registry.yarnpkg.com/flat-cache/-/flat-cache-1.3.4.tgz";
-        sha1 = "2c2ef77525cc2929007dfffa1dd314aa9c9dee6f";
+        sha512 = "570c81dcb92069c7e2936be1a91e2ebf6aef79baa60ef16ee2394dfc2d51cd6a09128f08ef3e10e34e288aa60292ae359a78bc1334279bde5e994f6c79c930b6";
       };
     }
     {
@@ -1366,7 +1366,7 @@
       path = fetchurl {
         name = "flat_cache___flat_cache_2.0.1.tgz";
         url  = "https://registry.yarnpkg.com/flat-cache/-/flat-cache-2.0.1.tgz";
-        sha1 = "5d296d6f04bda44a4630a301413bdbc2ec085ec0";
+        sha512 = "2e841eeb20ee50c0f3400107f2c82687831dea866773fecf8edc233454b3bde5ea487b7a91af5f3c1baca3b2067fd473e2eaa74a75a2147d81ff38f6e1ae5178";
       };
     }
     {
@@ -1374,7 +1374,7 @@
       path = fetchurl {
         name = "flatted___flatted_2.0.2.tgz";
         url  = "https://registry.yarnpkg.com/flatted/-/flatted-2.0.2.tgz";
-        sha1 = "4575b21e2bcee7434aa9be662f4b7b5f9c2b5138";
+        sha512 = "af9c06c7b61e3b0356365080d3043ceb32b20cb310afefd107cc72ef8338853a617e68e58a34d24971ae1fcae7bca6677d3f62fbbe7399df2370a74c4783ba8c";
       };
     }
     {
@@ -1414,7 +1414,7 @@
       path = fetchurl {
         name = "function_bind___function_bind_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/function-bind/-/function-bind-1.1.1.tgz";
-        sha1 = "a56899d3ea3c9bab874bb9773b7c5ede92f4895d";
+        sha512 = "c88a2f033317e3db05f18979f1f482589e6cbd22ee6a26cfc5740914b98139b4ee0abd0c7f52a23e8a4633d3621638980426df69ad8587a6eb790e803554c8d0";
       };
     }
     {
@@ -1430,7 +1430,7 @@
       path = fetchurl {
         name = "g_status___g_status_2.0.2.tgz";
         url  = "https://registry.yarnpkg.com/g-status/-/g-status-2.0.2.tgz";
-        sha1 = "270fd32119e8fc9496f066fe5fe88e0a6bc78b97";
+        sha512 = "910a04f6a1fe4f50072a04920f41e4bfdf1ba1b13dd082d0717005e30bc682cafbb85a8dbf09a1f23f8bab7974455b771371e349bbf607d6e2106704b691cb08";
       };
     }
     {
@@ -1438,7 +1438,7 @@
       path = fetchurl {
         name = "get_caller_file___get_caller_file_1.0.3.tgz";
         url  = "https://registry.yarnpkg.com/get-caller-file/-/get-caller-file-1.0.3.tgz";
-        sha1 = "f978fa4c90d1dfe7ff2d6beda2a515e713bdcf4a";
+        sha512 = "dedeab553a1ea197d848677c6282c54760c992242b22252b19c8ef157da60f0ddb9fa9363adc073744cd08b6c13bec3ca93be29a10e4bfe2d2b1c6c9635bc4eb";
       };
     }
     {
@@ -1446,7 +1446,7 @@
       path = fetchurl {
         name = "get_own_enumerable_property_symbols___get_own_enumerable_property_symbols_3.0.2.tgz";
         url  = "https://registry.yarnpkg.com/get-own-enumerable-property-symbols/-/get-own-enumerable-property-symbols-3.0.2.tgz";
-        sha1 = "b5fde77f22cbe35f390b4e089922c50bce6ef664";
+        sha512 = "23450157f5cecf55e42091c450331901bcc24e153f1fc0f19927e674670a3e7561bb655f16aaf7e23afdefbec8c9a4d8bf18de75686a5488a5103b0274fe46ea";
       };
     }
     {
@@ -1462,7 +1462,7 @@
       path = fetchurl {
         name = "get_stdin___get_stdin_6.0.0.tgz";
         url  = "https://registry.yarnpkg.com/get-stdin/-/get-stdin-6.0.0.tgz";
-        sha1 = "9e09bf712b360ab9225e812048f71fde9c89657b";
+        sha512 = "8e9e2d1dac3257bf9f92448acaf8ee2d9b306e552dcfe4902b34969c16e28b5e81b9992c265535c2e0585d8ef9afe76e87f965175babea83708bed99ce3299ee";
       };
     }
     {
@@ -1478,7 +1478,7 @@
       path = fetchurl {
         name = "get_stream___get_stream_4.1.0.tgz";
         url  = "https://registry.yarnpkg.com/get-stream/-/get-stream-4.1.0.tgz";
-        sha1 = "c1b255575f3dc21d59bfc79cd3d2b46b1c3a54b5";
+        sha512 = "18c6ade04279d7ad64232d877af2e5af896e363060be68f8d7729a400ee3b7857c078443b1fa4793b590f4656a7d8cb2c7c392fcbeba2a8c7eac944d9252caef";
       };
     }
     {
@@ -1494,7 +1494,7 @@
       path = fetchurl {
         name = "glob___glob_7.1.6.tgz";
         url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.6.tgz";
-        sha1 = "141f33b81a7c2492e125594307480c46679278a6";
+        sha512 = "2f06b1c3267bd8b93bbd920db4d36bcb05f466e2f24adadd0ed69b79f64a018e59189855b607739e5b917acc4d98f8ad1344803be3b6eac5931de292236c0c04";
       };
     }
     {
@@ -1510,7 +1510,7 @@
       path = fetchurl {
         name = "globals___globals_11.12.0.tgz";
         url  = "https://registry.yarnpkg.com/globals/-/globals-11.12.0.tgz";
-        sha1 = "ab8795338868a0babd8525758018c2a7eb95c42e";
+        sha512 = "58e069fc410652222c252a7bc1cbffcba30efa557d5289dc5aac6e15f9bc781c3358d8327c177a1b3f8878a43d8c29b28681fdf60d793374fe41a5471638b354";
       };
     }
     {
@@ -1526,7 +1526,7 @@
       path = fetchurl {
         name = "graceful_fs___graceful_fs_4.2.4.tgz";
         url  = "https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.2.4.tgz";
-        sha1 = "2256bde14d3632958c465ebc96dc467ca07a29fb";
+        sha512 = "5a328f34917bf5db490159e2525186587606cf68d6c53e9584dff89b535d91b6769ceb0417e708d44760aa5e7309186cfd5b10611beb5dcb7192d557654922c7";
       };
     }
     {
@@ -1558,7 +1558,7 @@
       path = fetchurl {
         name = "has_symbols___has_symbols_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/has-symbols/-/has-symbols-1.0.1.tgz";
-        sha1 = "9f5214758a44196c406d9bd76cebf81ec2dd31e8";
+        sha512 = "3cb72ca2abbef9d98421907eeada2d3452aaffb0e8f99d2ee284f4cca389365de560aeaf1b0c2eda18c7b3eebc38465b4e389413d6e03800576cffc6beb4b42a";
       };
     }
     {
@@ -1598,7 +1598,7 @@
       path = fetchurl {
         name = "has___has_1.0.3.tgz";
         url  = "https://registry.yarnpkg.com/has/-/has-1.0.3.tgz";
-        sha1 = "722d7cbfc1f6aa8241f16dd814e011e1f41e8796";
+        sha512 = "7f676f3b4554e8e7a3ed1916246ade8636f33008c5a79fd528fa79b53a56215e091c764ad7f0716c546d7ffb220364964ded3d71a0e656d618cd61086c14b8cf";
       };
     }
     {
@@ -1606,7 +1606,7 @@
       path = fetchurl {
         name = "hosted_git_info___hosted_git_info_2.8.8.tgz";
         url  = "https://registry.yarnpkg.com/hosted-git-info/-/hosted-git-info-2.8.8.tgz";
-        sha1 = "7539bd4bc1e0e0a895815a2e0262420b12858488";
+        sha512 = "7ffc330b641a581b3bb7d218a81e13dec475c6f8885625c94494d6065c7619fde0d178b9bc8ed8cb89285d0d5cf4e60318737db01cb50d0d8007c7ea6415a152";
       };
     }
     {
@@ -1614,7 +1614,7 @@
       path = fetchurl {
         name = "husky___husky_1.3.1.tgz";
         url  = "https://registry.yarnpkg.com/husky/-/husky-1.3.1.tgz";
-        sha1 = "26823e399300388ca2afff11cfa8a86b0033fae0";
+        sha512 = "f3a53ab155557f86f9358499d32beff3c7518014925d79876a2ab9a4fe0a0e3e495737702a006312d50f3a6f21728cad7b31706d4fbb828b57361a47772b2d96";
       };
     }
     {
@@ -1622,7 +1622,7 @@
       path = fetchurl {
         name = "iconv_lite___iconv_lite_0.4.24.tgz";
         url  = "https://registry.yarnpkg.com/iconv-lite/-/iconv-lite-0.4.24.tgz";
-        sha1 = "2022b4b25fbddc21d2f524974a474aafe733908b";
+        sha512 = "bf73179d901cbe7cb091350466898801cb657bb4575de79d391df5c3097b565ca85cee108bd6abbd27a73505a77b54dc4708422f51f02c8db56c4a9da63f3fac";
       };
     }
     {
@@ -1630,7 +1630,7 @@
       path = fetchurl {
         name = "ignore___ignore_3.3.10.tgz";
         url  = "https://registry.yarnpkg.com/ignore/-/ignore-3.3.10.tgz";
-        sha1 = "0a97fb876986e8081c631160f8f9f389157f0043";
+        sha512 = "3e0b3de7591a326e465cfecc3afc4444835ede0b1a563516166f9464f4aaf7162b890024b32860d1cb274b429748d443e4d98d75aa571298f11b8f7e00a87fba";
       };
     }
     {
@@ -1638,7 +1638,7 @@
       path = fetchurl {
         name = "ignore___ignore_4.0.6.tgz";
         url  = "https://registry.yarnpkg.com/ignore/-/ignore-4.0.6.tgz";
-        sha1 = "750e3db5862087b4737ebac8207ffd1ef27b25fc";
+        sha512 = "7321432aba9cfd875c5859e2261cc8e36f80cd2fa0370994cce485711090630c92b81041cbf2a3bb158b67f147107e8ca2ad4d8b330e056c9372ff0ee0e64832";
       };
     }
     {
@@ -1646,7 +1646,7 @@
       path = fetchurl {
         name = "ignore___ignore_5.1.4.tgz";
         url  = "https://registry.yarnpkg.com/ignore/-/ignore-5.1.4.tgz";
-        sha1 = "84b7b3dbe64552b6ef0eca99f6743dbec6d97adf";
+        sha512 = "3336d449a8644d6d6eec9a4a2a363b2c20117757d4e56dab2ddc6533891d91acae0b06489a392996e17d08cd5a2dec18260b8f0ea7b02da9b5f18e8053af40f0";
       };
     }
     {
@@ -1662,7 +1662,7 @@
       path = fetchurl {
         name = "import_fresh___import_fresh_3.2.1.tgz";
         url  = "https://registry.yarnpkg.com/import-fresh/-/import-fresh-3.2.1.tgz";
-        sha1 = "633ff618506e793af5ac91bf48b72677e15cbe66";
+        sha512 = "e9ed6ad5c9d63f64570fdfe47929311d2720e74f02757a975a05816844cd872b81173fa451994a6e887e2122be6d4fbe0e66c78a6541acecffcf33ded2c677b1";
       };
     }
     {
@@ -1694,7 +1694,7 @@
       path = fetchurl {
         name = "inherits___inherits_2.0.4.tgz";
         url  = "https://registry.yarnpkg.com/inherits/-/inherits-2.0.4.tgz";
-        sha1 = "0fa2c64f932917c3433a0ded55363aae37416b7c";
+        sha512 = "93fbc6697e3f6256b75b3c8c0af4d039761e207bea38ab67a8176ecd31e9ce9419cc0b2428c859d8af849c189233dcc64a820578ca572b16b8758799210a9ec1";
       };
     }
     {
@@ -1702,7 +1702,7 @@
       path = fetchurl {
         name = "inquirer___inquirer_3.3.0.tgz";
         url  = "https://registry.yarnpkg.com/inquirer/-/inquirer-3.3.0.tgz";
-        sha1 = "9dd2f2ad765dcab1ff0443b491442a20ba227dc9";
+        sha512 = "87ec6d9f29381302af1561eb518b1612b11547e8a02ad2dd721bbea3467544bed553f8d53056d88abd9ba7a6c08fc79f14dc56a875f4748b2ce9f250fbffaa79";
       };
     }
     {
@@ -1710,7 +1710,7 @@
       path = fetchurl {
         name = "inquirer___inquirer_6.5.2.tgz";
         url  = "https://registry.yarnpkg.com/inquirer/-/inquirer-6.5.2.tgz";
-        sha1 = "ad50942375d036d327ff528c08bd5fab089928ca";
+        sha512 = "727b65079821b81d22b8eeb93afa22f2880b1e2586b3fe7236bb5470a8c58524a255e0085690fb92869253d44cf26a57c396038bd45d61719031a394441ef271";
       };
     }
     {
@@ -1718,7 +1718,7 @@
       path = fetchurl {
         name = "internal_slot___internal_slot_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/internal-slot/-/internal-slot-1.0.2.tgz";
-        sha1 = "9c2e9fb3cd8e5e4256c6f45fe310067fcfa378a3";
+        sha512 = "d9c40d7f08407c92245382993e40c8f868f9c8d3676ea8b8d16f4681ee9d7e79384e8704566d340776dd88bf8920dadb1898a5d93787bcce2b1131b393f7ffd2";
       };
     }
     {
@@ -1742,7 +1742,7 @@
       path = fetchurl {
         name = "is_accessor_descriptor___is_accessor_descriptor_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/is-accessor-descriptor/-/is-accessor-descriptor-1.0.0.tgz";
-        sha1 = "169c2f6d3df1f992618072365c9b0ea1f6878656";
+        sha512 = "9b98671d391c56c3dfab1dc02a5cadb483dbec9f97ca41ef24fd81f5b6438e584b22812ae17a0aeb8560edba199555982ba2d463de1d60f104ecb87466464a71";
       };
     }
     {
@@ -1750,7 +1750,7 @@
       path = fetchurl {
         name = "is_arguments___is_arguments_1.0.4.tgz";
         url  = "https://registry.yarnpkg.com/is-arguments/-/is-arguments-1.0.4.tgz";
-        sha1 = "3faf966c7cba0ff437fb31f6250082fcf0448cf3";
+        sha512 = "c4f874466b7c344eb9b0dcefc94996808d6dcf798aabbe25180d262fc2d865ca08cca3b30e1e879ab626dddd7c93ad271deac2f00f4a9bc918bbcef37d21672c";
       };
     }
     {
@@ -1766,7 +1766,7 @@
       path = fetchurl {
         name = "is_buffer___is_buffer_1.1.6.tgz";
         url  = "https://registry.yarnpkg.com/is-buffer/-/is-buffer-1.1.6.tgz";
-        sha1 = "efaa2ea9daa0d7ab2ea13a97b2b8ad51fefbe8be";
+        sha512 = "35c7402f0a579139b966fbdb93ba303944af56f04a0e028fe7f7b07d71339e64057ece194666a739e2814e34558e46b7405a0de9727ef45dd44aa7c7a93694e7";
       };
     }
     {
@@ -1774,7 +1774,7 @@
       path = fetchurl {
         name = "is_callable___is_callable_1.1.5.tgz";
         url  = "https://registry.yarnpkg.com/is-callable/-/is-callable-1.1.5.tgz";
-        sha1 = "f7e46b596890456db74e7f6e976cb3273d06faab";
+        sha512 = "1122afe6c302241da39c74d66773b98ad1be3b5dbc1ecbace0ae10875876fdc827daf6e09cb495a9f578e8078903d0f911e78b6bdc3cd4a51732d9f7e33857f9";
       };
     }
     {
@@ -1782,7 +1782,7 @@
       path = fetchurl {
         name = "is_ci___is_ci_2.0.0.tgz";
         url  = "https://registry.yarnpkg.com/is-ci/-/is-ci-2.0.0.tgz";
-        sha1 = "6bc6334181810e04b5c22b3d589fdca55026404c";
+        sha512 = "61f253eeb929401d2ea5db1d1cb196aef84125f71fccd35ac180cd232417273d0856219fef93bc1013ca49dbf0dab17e2c60ac5f8159f2d72bddbd7d2dc66ae3";
       };
     }
     {
@@ -1798,7 +1798,7 @@
       path = fetchurl {
         name = "is_data_descriptor___is_data_descriptor_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/is-data-descriptor/-/is-data-descriptor-1.0.0.tgz";
-        sha1 = "d84876321d0e7add03990406abbbbd36ba9268c7";
+        sha512 = "8db457cb5166b40a028d0915988558c2ebaa0c551b68e7838e679dd6d3863ebb0c86d240e2b0fdb64800d05d6a2778111515dc1d856475e68fe74439ac4fe32d";
       };
     }
     {
@@ -1806,7 +1806,7 @@
       path = fetchurl {
         name = "is_date_object___is_date_object_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/is-date-object/-/is-date-object-1.0.2.tgz";
-        sha1 = "bda736f2cd8fd06d32844e7743bfa7494c3bfd7e";
+        sha512 = "5129434f9db8c28434f1aa19173877fd9e9c87d63f1165c41d0fc06913744a42aae2dd89c36476df7f6d4979b0b95a18ecb2e50426ce225c769b23ff2f9ce4d2";
       };
     }
     {
@@ -1814,7 +1814,7 @@
       path = fetchurl {
         name = "is_descriptor___is_descriptor_0.1.6.tgz";
         url  = "https://registry.yarnpkg.com/is-descriptor/-/is-descriptor-0.1.6.tgz";
-        sha1 = "366d8240dde487ca51823b1ab9f07a10a78251ca";
+        sha512 = "6af0d8af4481dc3c0ef73b0ca2fd20282112158a829c4e21abfe33dd375496e904cb9b7d0b4611abb1cbaec379d8d01ca9729a7a97820f49fe0746ab9d51b71e";
       };
     }
     {
@@ -1822,7 +1822,7 @@
       path = fetchurl {
         name = "is_descriptor___is_descriptor_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/is-descriptor/-/is-descriptor-1.0.2.tgz";
-        sha1 = "3b159746a66604b04f8c81524ba365c5f14d86ec";
+        sha512 = "d9e8ace56a90195ee97a8a03c8b98d10f52ba6cf7e4975f973da4bdf1101fb87bd1e71ae0daee607b907c47c3809ba92f64d53da1387de688bf27f16b62615b6";
       };
     }
     {
@@ -1846,7 +1846,7 @@
       path = fetchurl {
         name = "is_extendable___is_extendable_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/is-extendable/-/is-extendable-1.0.1.tgz";
-        sha1 = "a7470f9e426733d81bd81e1155264e3a3507cab4";
+        sha512 = "6ab9d73314f5861a0aa3d9352d976694dc897430dfcb6bf47d78c5966a24e3e8bcba5ffa5a56d581ef5b84cef83a934f40f306513a03b73f8a5dad4f9de27138";
       };
     }
     {
@@ -1878,7 +1878,7 @@
       path = fetchurl {
         name = "is_glob___is_glob_4.0.1.tgz";
         url  = "https://registry.yarnpkg.com/is-glob/-/is-glob-4.0.1.tgz";
-        sha1 = "7567dbe9f2f5e2467bc77ab83c4a29482407a5dc";
+        sha512 = "e46d2d2ad05314898ea839cb076846e81a76a9c28415dba8e2d66ef4c4ff1fa350bff821872df4a39e6e7da7f127f2dd1fbf4b2ecd8a7eb9fce532cac80ec152";
       };
     }
     {
@@ -1902,7 +1902,7 @@
       path = fetchurl {
         name = "is_observable___is_observable_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/is-observable/-/is-observable-1.1.0.tgz";
-        sha1 = "b3e986c8f44de950867cab5403f5a3465005975e";
+        sha512 = "36a09ae126b677ebbb05673a0ae91a39b1b7161f8253d6ef8b16e9717621cb656f612eef54621d0209c84b92acdc0fdcaa4e2b79b2c9f6cf3306cb53d9a2a720";
       };
     }
     {
@@ -1918,7 +1918,7 @@
       path = fetchurl {
         name = "is_path_in_cwd___is_path_in_cwd_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/is-path-in-cwd/-/is-path-in-cwd-1.0.1.tgz";
-        sha1 = "5ac48b345ef675339bd6c7a48a912110b241cf52";
+        sha512 = "1635754535b8f04ec258cede13f276349bc010455e92d79c0c15411391e1de733525dd24be11ed5faf0faf7c6c0dff39ef1b77638024c1550b2b5564bbad9a69";
       };
     }
     {
@@ -1934,7 +1934,7 @@
       path = fetchurl {
         name = "is_plain_object___is_plain_object_2.0.4.tgz";
         url  = "https://registry.yarnpkg.com/is-plain-object/-/is-plain-object-2.0.4.tgz";
-        sha1 = "2c163b3fafb1b606d9d17928f05c2a1c38e07677";
+        sha512 = "8793e98179168ad737f0104c61ac1360c5891c564956706ab85139ef11698c1f29245885ea067e6d4f96c88ff2a9788547999d2ec81835a3def2e6a8e94bfd3a";
       };
     }
     {
@@ -1942,7 +1942,7 @@
       path = fetchurl {
         name = "is_promise___is_promise_2.2.2.tgz";
         url  = "https://registry.yarnpkg.com/is-promise/-/is-promise-2.2.2.tgz";
-        sha1 = "39ab959ccbf9a774cf079f7b40c7a26f763135f1";
+        sha512 = "fa53f8ffa94a5017d08d9da97714e166f2d401a7e665bf0e03115bf175ed890992df920d82bf3985d386a04b35db87b3d450a7649b7a8dabbf4fe6a5879f1015";
       };
     }
     {
@@ -1950,7 +1950,7 @@
       path = fetchurl {
         name = "is_regex___is_regex_1.0.5.tgz";
         url  = "https://registry.yarnpkg.com/is-regex/-/is-regex-1.0.5.tgz";
-        sha1 = "39d589a358bf18967f726967120b8fc1aed74eae";
+        sha512 = "be5296d7b48dab8e28c2fe40411dc2ab46d03c46fcfa417750a6767e264d396b73b581398b40b3099c450f03b9f2a00e5adc5d05154efd5e508a7d708c2a8561";
       };
     }
     {
@@ -1966,7 +1966,7 @@
       path = fetchurl {
         name = "is_resolvable___is_resolvable_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/is-resolvable/-/is-resolvable-1.1.0.tgz";
-        sha1 = "fb18f87ce1feb925169c9a407c19318a3206ed88";
+        sha512 = "aa00d85c5491e56bc47ee4b974c8faa133046ebad268cd02ac5936622abf8179c1bc3f6931ada3197c728462dfbe1669b8c65ed7c089a45c40b77091b38d8d32";
       };
     }
     {
@@ -1982,7 +1982,7 @@
       path = fetchurl {
         name = "is_string___is_string_1.0.5.tgz";
         url  = "https://registry.yarnpkg.com/is-string/-/is-string-1.0.5.tgz";
-        sha1 = "40493ed198ef3ff477b8c7f92f644ec82a5cd3a6";
+        sha512 = "6ee63a54d463850322175a960e8ba5a199506d18433c279bc314a3c4c8f181e9984f8e9831dd8d474fc7f9f06111f597e00ff0f53049fa897ea24a8928513abd";
       };
     }
     {
@@ -1990,7 +1990,7 @@
       path = fetchurl {
         name = "is_symbol___is_symbol_1.0.3.tgz";
         url  = "https://registry.yarnpkg.com/is-symbol/-/is-symbol-1.0.3.tgz";
-        sha1 = "38e1014b9e6329be0de9d24a414fd7441ec61937";
+        sha512 = "3b08a385a45282abe19bfd19740717359b7d95874a1697110d3e542d4b985cfa13efde1434e754fa0a53e91ce8edbe15d87525fe8a7a1aa63cf78019c2ff5f69";
       };
     }
     {
@@ -1998,7 +1998,7 @@
       path = fetchurl {
         name = "is_windows___is_windows_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/is-windows/-/is-windows-1.0.2.tgz";
-        sha1 = "d1850eb9791ecd18e6182ce12a30f396634bb19d";
+        sha512 = "7972b55089ead9b3e68f25fa7b754723330ba1b73827de22e005a7f87a6adce5392a4ad10bde8e01c4773d127fa46bba9bc4d19c11cff5d917415b13fc239520";
       };
     }
     {
@@ -2038,7 +2038,7 @@
       path = fetchurl {
         name = "js_tokens___js_tokens_4.0.0.tgz";
         url  = "https://registry.yarnpkg.com/js-tokens/-/js-tokens-4.0.0.tgz";
-        sha1 = "19203fb59991df98e3a287050d4647cdeaf32499";
+        sha512 = "45d2547e5704ddc5332a232a420b02bb4e853eef5474824ed1b7986cf84737893a6a9809b627dca02b53f5b7313a9601b690f690233a49bce0e026aeb16fcf29";
       };
     }
     {
@@ -2054,7 +2054,7 @@
       path = fetchurl {
         name = "js_yaml___js_yaml_3.13.1.tgz";
         url  = "https://registry.yarnpkg.com/js-yaml/-/js-yaml-3.13.1.tgz";
-        sha1 = "aff151b30bfdfa8e49e05da22e7415e9dfa37847";
+        sha512 = "61f6dc3bb8d70ddca3d031b16154a549e40d1db0fb5cf5afad559e554ba3ad0128673589211ac23e8ca4ea42fa2008c01b622894c2b84f484d51ed07394b3927";
       };
     }
     {
@@ -2062,7 +2062,7 @@
       path = fetchurl {
         name = "jsesc___jsesc_2.5.2.tgz";
         url  = "https://registry.yarnpkg.com/jsesc/-/jsesc-2.5.2.tgz";
-        sha1 = "80564d2e483dacf6e8ef209650a67df3f0c283a4";
+        sha512 = "398bbb5c4ce39024370b93ecdd0219b107cda6aa09c99640f7dc1df5a59dd39342b42e6958e91284ada690be875d047afc2cb695b35d3e5641a6e4075c4eb780";
       };
     }
     {
@@ -2070,7 +2070,7 @@
       path = fetchurl {
         name = "json_parse_better_errors___json_parse_better_errors_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/json-parse-better-errors/-/json-parse-better-errors-1.0.2.tgz";
-        sha1 = "bb867cfb3450e69107c131d1c514bab3dc8bcaa9";
+        sha512 = "9abab264a7d7e4484bee1bea715e961b5c988e78deb980f30e185c00052babc3e8f3934140124ff990d44fbe6a650f7c22452806a76413192e90e53b4ecdb0af";
       };
     }
     {
@@ -2086,7 +2086,7 @@
       path = fetchurl {
         name = "json_schema_traverse___json_schema_traverse_0.4.1.tgz";
         url  = "https://registry.yarnpkg.com/json-schema-traverse/-/json-schema-traverse-0.4.1.tgz";
-        sha1 = "69f6a87d9513ab8bb8fe63bdb0979c448e684660";
+        sha512 = "c5b6c21f9742614e53f0b704861ba1ec727cf075ee5b7aac237634cce64529f6441dca5688753f271ce4eb6f41aec69bfe63221d0b62f7030ffbce3944f7b756";
       };
     }
     {
@@ -2102,7 +2102,7 @@
       path = fetchurl {
         name = "jsx_ast_utils___jsx_ast_utils_2.2.3.tgz";
         url  = "https://registry.yarnpkg.com/jsx-ast-utils/-/jsx-ast-utils-2.2.3.tgz";
-        sha1 = "8a9364e402448a3ce7f14d357738310d9248054f";
+        sha512 = "11d20714c9bed413f29e928ea5d3ea88eb2f9c8ac89d11890fb6f33d974f9238ad404aa976952e169ab84f49e9645293881dd185615d18dfa8a8e2487610e140";
       };
     }
     {
@@ -2126,7 +2126,7 @@
       path = fetchurl {
         name = "kind_of___kind_of_5.1.0.tgz";
         url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-5.1.0.tgz";
-        sha1 = "729c91e2d857b7a419a1f9aa65685c4c33f5845d";
+        sha512 = "346104ae71fa176bd4b970e1f8e95b70a5bbff039c7dd447699ed55ada82ced7c7ae2ffef982a63f9d4e7567863eea8239b6ba924d8e4dee5dd365664c1f343f";
       };
     }
     {
@@ -2134,7 +2134,7 @@
       path = fetchurl {
         name = "kind_of___kind_of_6.0.3.tgz";
         url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-6.0.3.tgz";
-        sha1 = "07c05034a6c349fa06e24fa35aa76db4580ce4dd";
+        sha512 = "75c4b5ba5fbdb66783f794fec76f3f7a12e077d98435adcbb2f0d3b739b7bf20443bb44fa6dbc00feb78e165576948d305172ba45785942f160abb94478e7a87";
       };
     }
     {
@@ -2158,7 +2158,7 @@
       path = fetchurl {
         name = "lint_staged___lint_staged_8.2.1.tgz";
         url  = "https://registry.yarnpkg.com/lint-staged/-/lint-staged-8.2.1.tgz";
-        sha1 = "752fcf222d9d28f323a3b80f1e668f3654ff221f";
+        sha512 = "9f4b43191feb4c28103705e751ffde588a4f35d7465b10b7d80353358b23da4d368996fb0b3e68c76b72b7006efb6af4cc35cc10c2b0ed8f4e0ffaac6afe7ad4";
       };
     }
     {
@@ -2174,7 +2174,7 @@
       path = fetchurl {
         name = "listr_update_renderer___listr_update_renderer_0.5.0.tgz";
         url  = "https://registry.yarnpkg.com/listr-update-renderer/-/listr-update-renderer-0.5.0.tgz";
-        sha1 = "4ea8368548a7b8aecb7e06d8c95cb45ae2ede6a2";
+        sha512 = "b4a46c6692b3f06486aa823ff9c68f99faf2a626aaf8e4026ddf82a2f102db8ba4d61f79da5563e6c0bb4aac85526f8e689e4737f6b560bb79722b7614c36c14";
       };
     }
     {
@@ -2182,7 +2182,7 @@
       path = fetchurl {
         name = "listr_verbose_renderer___listr_verbose_renderer_0.5.0.tgz";
         url  = "https://registry.yarnpkg.com/listr-verbose-renderer/-/listr-verbose-renderer-0.5.0.tgz";
-        sha1 = "f1132167535ea4c1261102b9f28dac7cba1e03db";
+        sha512 = "d383c33ea4a5b2a20e69a68667ee35beae457a323d6aea9322789c1519dd081804ddb5c6f03e96d48fa65a193ed67a9b1e6ca195affa054adde4e4a21f02915f";
       };
     }
     {
@@ -2190,7 +2190,7 @@
       path = fetchurl {
         name = "listr___listr_0.14.3.tgz";
         url  = "https://registry.yarnpkg.com/listr/-/listr-0.14.3.tgz";
-        sha1 = "2fea909604e434be464c50bddba0d496928fa586";
+        sha512 = "466025eecbb7e4115dff1a0c6a6463a481388f7bfe2f6f28f024f96210174099b57c3fb597d9e05d8f09010449fad14ada2e678ef8b489150a574f6f3f003488";
       };
     }
     {
@@ -2214,7 +2214,7 @@
       path = fetchurl {
         name = "locate_path___locate_path_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/locate-path/-/locate-path-3.0.0.tgz";
-        sha1 = "dbec3b3ab759758071b58fe59fc41871af21400e";
+        sha512 = "ec03bbe3cc169c884da80b9ab72d995879101d148d7cf548b0f21fc043963b6d8099aa15ad66af94e70c4799f34cb358be9dfa5f6db4fe669a46cade7351bae4";
       };
     }
     {
@@ -2230,7 +2230,7 @@
       path = fetchurl {
         name = "lodash.merge___lodash.merge_4.6.2.tgz";
         url  = "https://registry.yarnpkg.com/lodash.merge/-/lodash.merge-4.6.2.tgz";
-        sha1 = "558aa53b43b661e1925a0afdfa36a9a1085fe57a";
+        sha512 = "d0aa63a97455beb6320ac5f5b3047f5d32b4bdae9542440ce8c368ecfa96efb0728c086801103c11facfd4de3e2a52a3f184b46540ad453fd852e872603ba321";
       };
     }
     {
@@ -2246,7 +2246,7 @@
       path = fetchurl {
         name = "lodash___lodash_4.17.15.tgz";
         url  = "https://registry.yarnpkg.com/lodash/-/lodash-4.17.15.tgz";
-        sha1 = "b447f6670a0455bbfeedd11392eff330ea097548";
+        sha512 = "f3139c447bc28e7a1c752e5ca705d05d5ce69a1e5ee7eb1a136406a1e4266ca9914ba277550a693ce22dd0c9e613ee31959a2e9b2d063c6d03d0c54841b340d4";
       };
     }
     {
@@ -2262,7 +2262,7 @@
       path = fetchurl {
         name = "log_symbols___log_symbols_2.2.0.tgz";
         url  = "https://registry.yarnpkg.com/log-symbols/-/log-symbols-2.2.0.tgz";
-        sha1 = "5740e1c5d6f0dfda4ad9323b5332107ef6b4c40a";
+        sha512 = "55e20016c97221eac424b5c7ce279da366dab0a6cc2ad4f0def7e7e48cc6d174e38405442723479cbda9eef73ec010d2750b94a4dc37336bbac5bf50b0063912";
       };
     }
     {
@@ -2286,7 +2286,7 @@
       path = fetchurl {
         name = "loglevel___loglevel_1.6.8.tgz";
         url  = "https://registry.yarnpkg.com/loglevel/-/loglevel-1.6.8.tgz";
-        sha1 = "8a25fb75d092230ecd4457270d80b54e28011171";
+        sha512 = "6ec53bfa073d009d92aa9cf1c14dfed5f79d97ccc09ed6ed0b95d896ddecda3d6125c9f63ec5d29a037c4da2c6fc9d7fda6a1de3e704ff7bcd2fbd3f73544d08";
       };
     }
     {
@@ -2294,7 +2294,7 @@
       path = fetchurl {
         name = "loose_envify___loose_envify_1.4.0.tgz";
         url  = "https://registry.yarnpkg.com/loose-envify/-/loose-envify-1.4.0.tgz";
-        sha1 = "71ee51fa7be4caec1a63839f7e682d8132d30caf";
+        sha512 = "972bb13c6aff59f86b95e9b608bfd472751cd7372a280226043cee918ed8e45ff242235d928ebe7d12debe5c351e03324b0edfeb5d54218e34f04b71452a0add";
       };
     }
     {
@@ -2302,7 +2302,7 @@
       path = fetchurl {
         name = "lru_cache___lru_cache_4.1.5.tgz";
         url  = "https://registry.yarnpkg.com/lru-cache/-/lru-cache-4.1.5.tgz";
-        sha1 = "8bbe50ea85bed59bc9e33dcab8235ee9bcf443cd";
+        sha512 = "b166656c43f63ac1cd917acc97919893f8ca93bd0c06783a514e1823fa860d86e07fa61b3f812f9aa2126d70a826244ab3ed5b4a9147560431bc9d7b176962e6";
       };
     }
     {
@@ -2310,7 +2310,7 @@
       path = fetchurl {
         name = "make_plural___make_plural_4.3.0.tgz";
         url  = "https://registry.yarnpkg.com/make-plural/-/make-plural-4.3.0.tgz";
-        sha1 = "f23de08efdb0cac2e0c9ba9f315b0dff6b4c2735";
+        sha512 = "c5361de09547a52096f9aa83a1feb0fcc79b68c54d4d56016616c1fef8b9d77c577623d3f7624c542a3426af16d94667cd84457956d0890f88db9975dc9b8abc";
       };
     }
     {
@@ -2342,7 +2342,7 @@
       path = fetchurl {
         name = "matcher___matcher_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/matcher/-/matcher-1.1.1.tgz";
-        sha1 = "51d8301e138f840982b338b116bb0c09af62c1c2";
+        sha512 = "f819aac5622e6ca4d128d5b1fda8670a4937986f26eceb6ead596aaba1e2a231894dde615586e0666e96cdc60f0a807e2814f855de91ed64911b63800cd6828e";
       };
     }
     {
@@ -2358,7 +2358,7 @@
       path = fetchurl {
         name = "messageformat_parser___messageformat_parser_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/messageformat-parser/-/messageformat-parser-1.1.0.tgz";
-        sha1 = "13ba2250a76bbde8e0fca0dbb3475f95c594a90a";
+        sha512 = "1f07a6e86dccb0a0cb4b516d051188b3c4f9d0fd50d34af7b2b4ba40978f0856da77d7ead27631c1fdeb9d4d81ade029446866a4a315ee8648d3a4b2d5cf533c";
       };
     }
     {
@@ -2366,7 +2366,7 @@
       path = fetchurl {
         name = "messageformat___messageformat_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/messageformat/-/messageformat-1.1.1.tgz";
-        sha1 = "ceaa2e6c86929d4807058275a7372b1bd963bdf6";
+        sha512 = "434b97703b45e69119b154b28730ce1a06592baca437bf5563d0b053736fd20b2ac7ad818dd256d0c4feeb75241d0e1ec5edc7137dd9971476fd8c2825aad14e";
       };
     }
     {
@@ -2374,7 +2374,7 @@
       path = fetchurl {
         name = "micromatch___micromatch_3.1.10.tgz";
         url  = "https://registry.yarnpkg.com/micromatch/-/micromatch-3.1.10.tgz";
-        sha1 = "70859bc95c9840952f359a068a3fc49f9ecfac23";
+        sha512 = "3168a4825f67f4cdf0f9ba6c6371def0bfb0f5e17ddf7f31465f0800ee6f8838b3c12cf3885132533a36c6bae5a01eb80036d37fcb80f2f46aaadb434ce99c72";
       };
     }
     {
@@ -2382,7 +2382,7 @@
       path = fetchurl {
         name = "mimic_fn___mimic_fn_1.2.0.tgz";
         url  = "https://registry.yarnpkg.com/mimic-fn/-/mimic-fn-1.2.0.tgz";
-        sha1 = "820c86a39334640e99516928bd03fca88057d022";
+        sha512 = "8dff38bb1cf08ae88854a88e2e97d893b378e934b2f2e6d3a279a7798f6fae91cd027a74401b76071595f5d3b7fe3f81a1501bf9ae46e980cf5b73391ce74c59";
       };
     }
     {
@@ -2390,7 +2390,7 @@
       path = fetchurl {
         name = "minimatch___minimatch_3.0.4.tgz";
         url  = "https://registry.yarnpkg.com/minimatch/-/minimatch-3.0.4.tgz";
-        sha1 = "5166e286457f03306064be5497e8dbb0c3d32083";
+        sha512 = "c891d5404872a8f2d44e0b7d07cdcf5eee96debc7832fbc7bd252f4e8a20a70a060ce510fb20eb4741d1a2dfb23827423bbbb8857de959fb7a91604172a87450";
       };
     }
     {
@@ -2398,7 +2398,15 @@
       path = fetchurl {
         name = "minimist___minimist_1.2.5.tgz";
         url  = "https://registry.yarnpkg.com/minimist/-/minimist-1.2.5.tgz";
-        sha1 = "67d66014b66a6a8aaa0c083c5fd58df4e4e97602";
+        sha512 = "14cf6735462b4410042d9413df179943b7e630e060ea758d989293720b0979a2ecb4ffd43835691acaf93a15e185783a7feaad27cba267e3d4c640d67202172f";
+      };
+    }
+    {
+      name = "minipass___minipass_3.3.4.tgz";
+      path = fetchurl {
+        name = "minipass___minipass_3.3.4.tgz";
+        url  = "https://registry.yarnpkg.com/minipass/-/minipass-3.3.4.tgz";
+        sha512 = "23d58f6d61c21aef16fba9356621a93eed069282817a8ae47ca36e00504d4b51cd149be47bcdacc6f2396f370236958fa2b90e3b9410fb3a26cf3c11c5e8d78b";
       };
     }
     {
@@ -2406,7 +2414,7 @@
       path = fetchurl {
         name = "mixin_deep___mixin_deep_1.3.2.tgz";
         url  = "https://registry.yarnpkg.com/mixin-deep/-/mixin-deep-1.3.2.tgz";
-        sha1 = "1120b43dc359a785dce65b55b82e257ccf479566";
+        sha512 = "591a039fffe65c1889d47e34aea6b7bc7d2da1e3f04ac19be398889d6953c926be52ee24ded6144b16b6bf52aa0222edbe5ad2cda131a92d60b64f7a03dcef10";
       };
     }
     {
@@ -2414,7 +2422,7 @@
       path = fetchurl {
         name = "mkdirp___mkdirp_0.5.5.tgz";
         url  = "https://registry.yarnpkg.com/mkdirp/-/mkdirp-0.5.5.tgz";
-        sha1 = "d91cefd62d1436ca0f41620e251288d420099def";
+        sha512 = "34a98094449fea3306ca6d7ef91d116bbc2f855fb0156eb715a48e14fc116a1bde6b480c51c19485578083fd010b4c22bfd8a1e4d60f0755a7d54108d7f2fec5";
       };
     }
     {
@@ -2430,7 +2438,7 @@
       path = fetchurl {
         name = "ms___ms_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/ms/-/ms-2.1.2.tgz";
-        sha1 = "d09d1f357b443f493382a8eb3ccd183872ae6009";
+        sha512 = "b0690fc7e56332d980e8c5f6ee80381411442c50996784b85ea7863970afebcb53fa36f7be4fd1c9a2963f43d32b25ad98b48cd1bf9a7544c4bdbb353c4687db";
       };
     }
     {
@@ -2446,7 +2454,7 @@
       path = fetchurl {
         name = "nanomatch___nanomatch_1.2.13.tgz";
         url  = "https://registry.yarnpkg.com/nanomatch/-/nanomatch-1.2.13.tgz";
-        sha1 = "b87a8aa4fc0de8fe6be88895b38983ff265bd119";
+        sha512 = "7e9a1ed93d116c7c014c150e7ed01f04f683122d3ab9f6946a2d2613a627d6469c7374a74c4adf6ff87e5fde155f323ae2b2851d82265d2bddc061829b03aa08";
       };
     }
     {
@@ -2462,7 +2470,7 @@
       path = fetchurl {
         name = "nice_try___nice_try_1.0.5.tgz";
         url  = "https://registry.yarnpkg.com/nice-try/-/nice-try-1.0.5.tgz";
-        sha1 = "a3378a7696ce7d223e88fc9b764bd7ef1089e366";
+        sha512 = "d67878e5d79e6f9a25358ede5fcd8190f3bb492c51e524982623d3ad3745515630025f0228c03937d3e34d89078918e2b15731710d475dd2e1c76ab1c49ccb35";
       };
     }
     {
@@ -2478,7 +2486,7 @@
       path = fetchurl {
         name = "normalize_package_data___normalize_package_data_2.5.0.tgz";
         url  = "https://registry.yarnpkg.com/normalize-package-data/-/normalize-package-data-2.5.0.tgz";
-        sha1 = "e66db1838b200c1dfc233225d12cb36520e234a8";
+        sha512 = "ff908c3774f44785d38f80dc19a7b1a3eae8652752156ff400e39344eae3c73086d70ad65c4b066d129ebe39482fe643138b19949af9103e185b4caa9a42be78";
       };
     }
     {
@@ -2486,7 +2494,7 @@
       path = fetchurl {
         name = "npm_path___npm_path_2.0.4.tgz";
         url  = "https://registry.yarnpkg.com/npm-path/-/npm-path-2.0.4.tgz";
-        sha1 = "c641347a5ff9d6a09e4d9bce5580c4f505278e64";
+        sha512 = "205b23d11f42ed9751e5c3fe113df8daaefbb9245db563a55a98a1e5e0be96edbdb480db3448036f3815279505bd81d68710d9e5316425a7c58a83b4a4f4230b";
       };
     }
     {
@@ -2534,7 +2542,7 @@
       path = fetchurl {
         name = "object_inspect___object_inspect_1.7.0.tgz";
         url  = "https://registry.yarnpkg.com/object-inspect/-/object-inspect-1.7.0.tgz";
-        sha1 = "f4f6bd181ad77f006b5ece60bd0b6f398ff74a67";
+        sha512 = "6bba441dd875c4a200813c9250680b331ff1c0366c90dd5477a7a061837711d456e1930f3440d44c5fa1c32d8b502f8197e4b22d700d9f0cff8f287faaeb4a53";
       };
     }
     {
@@ -2542,7 +2550,7 @@
       path = fetchurl {
         name = "object_is___object_is_1.1.2.tgz";
         url  = "https://registry.yarnpkg.com/object-is/-/object-is-1.1.2.tgz";
-        sha1 = "c5d2e87ff9e119f78b7a088441519e2eec1573b6";
+        sha512 = "e651c2cfed2eb9f17ac19ec2445589377869f09a9b96982f7b4e94e42310ddffffea20e33ebd8f128f4c5828c4b2c0ec6be51910be0f905a6bf81328a7a68acd";
       };
     }
     {
@@ -2550,7 +2558,7 @@
       path = fetchurl {
         name = "object_keys___object_keys_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/object-keys/-/object-keys-1.1.1.tgz";
-        sha1 = "1c47f272df277f3b1daf061677d9c82e2322c60e";
+        sha512 = "36e00449439432b9485ce7c72b30fa6e93eeded62ddf1be335d44843e15e4f494d6f82bc591ef409a0f186e360b92d971be1a39323303b3b0de5992d2267e12c";
       };
     }
     {
@@ -2566,7 +2574,7 @@
       path = fetchurl {
         name = "object.assign___object.assign_4.1.0.tgz";
         url  = "https://registry.yarnpkg.com/object.assign/-/object.assign-4.1.0.tgz";
-        sha1 = "968bf1100d7956bb3ca086f006f846b3bc4008da";
+        sha512 = "7b11c97aaea404a8f9f26a86c9343d0c5beb642fde47a3b0c73a0cf58468181aab5d8a27685c8688532e73d559ad77fb0daaeb784c0ca6eac6ddd77e08dc96e7";
       };
     }
     {
@@ -2574,7 +2582,7 @@
       path = fetchurl {
         name = "object.entries___object.entries_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/object.entries/-/object.entries-1.1.1.tgz";
-        sha1 = "ee1cf04153de02bb093fec33683900f57ce5399b";
+        sha512 = "8a5a91ec181dc997ad26eb660cf7d70837df19ad3f6339768af54da5bc7f83851e5ab09d467143501aca2462e11a27911c30139f26575817826f6f64f42272b1";
       };
     }
     {
@@ -2582,7 +2590,7 @@
       path = fetchurl {
         name = "object.fromentries___object.fromentries_2.0.2.tgz";
         url  = "https://registry.yarnpkg.com/object.fromentries/-/object.fromentries-2.0.2.tgz";
-        sha1 = "4a09c9b9bb3843dd0f89acdb517a794d4f355ac9";
+        sha512 = "af7662047ecc429a432552f1e9f843eb5f0628d1b8d026581fdc20c1d84ac410c36d082379618677802d91969df38776f75631bd67bb6c91ae13ae409e1d1dc5";
       };
     }
     {
@@ -2598,7 +2606,7 @@
       path = fetchurl {
         name = "object.values___object.values_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/object.values/-/object.values-1.1.1.tgz";
-        sha1 = "68a99ecde356b7e9295a3c5e0ce31dc8c953de5e";
+        sha512 = "5936b9e20d8af22bb49264bfbacd7c8c499dbf56b85a2fff059fc34d5604707d1784b3393587690c78dade0b79ed5ad92dc3403b658603e2a95ac0c1687b7a78";
       };
     }
     {
@@ -2622,7 +2630,7 @@
       path = fetchurl {
         name = "optionator___optionator_0.8.3.tgz";
         url  = "https://registry.yarnpkg.com/optionator/-/optionator-0.8.3.tgz";
-        sha1 = "84fa1d036fe9d3c7e21d99884b601167ec8fb495";
+        sha512 = "f885bda4009d9375d69a64d71bc9b7ba919426cb795d11b3c4c4635f302e2755e720536f7e18e322e6240efcac9cf43bab3a95ccbb7bf010abba7b6a4615906c";
       };
     }
     {
@@ -2630,7 +2638,7 @@
       path = fetchurl {
         name = "os_locale___os_locale_2.1.0.tgz";
         url  = "https://registry.yarnpkg.com/os-locale/-/os-locale-2.1.0.tgz";
-        sha1 = "42bc2900a6b5b8bd17376c8e882b65afccf24bf2";
+        sha512 = "decb251b7cc96c461c682e18540bc3a2b8c6c5ceedbfa2950139cb3d938d8a58ec52772f8a17bd050a15084b34459d6499fe0793d381aa565f259588e066a728";
       };
     }
     {
@@ -2654,7 +2662,7 @@
       path = fetchurl {
         name = "p_limit___p_limit_1.3.0.tgz";
         url  = "https://registry.yarnpkg.com/p-limit/-/p-limit-1.3.0.tgz";
-        sha1 = "b86bd5f0c25690911c7590fcbfc2010d54b3ccb8";
+        sha512 = "bef717b0b009f43af9ad038f93bb68650649029065d8ae09e9d00d4ac12e87a408e3525872c4bfaa14c66bd12b2145202b758d428258bf2971be3aa68aa100f5";
       };
     }
     {
@@ -2662,7 +2670,7 @@
       path = fetchurl {
         name = "p_limit___p_limit_2.3.0.tgz";
         url  = "https://registry.yarnpkg.com/p-limit/-/p-limit-2.3.0.tgz";
-        sha1 = "3dd33c647a214fdfffd835933eb086da0dc21db1";
+        sha512 = "ffff3c985592271f25c42cf07400014c92f6332581d76f9e218ecc0cbd92a8b98091e294f6ac51bd6b92c938e6dc5526a4110cb857dc90022a11a546503c5beb";
       };
     }
     {
@@ -2678,7 +2686,7 @@
       path = fetchurl {
         name = "p_locate___p_locate_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/p-locate/-/p-locate-3.0.0.tgz";
-        sha1 = "322d69a05c0264b25997d9f40cd8a891ab0064a4";
+        sha512 = "c7ed76c3f4e8fb81857e0261044a620dc2e8cd12467a063e122effcf4b522e4326c4664dc9b54c49f5a3f5a267f19e4573b74150d24e39580fbf61fb230ba549";
       };
     }
     {
@@ -2686,7 +2694,7 @@
       path = fetchurl {
         name = "p_map___p_map_1.2.0.tgz";
         url  = "https://registry.yarnpkg.com/p-map/-/p-map-1.2.0.tgz";
-        sha1 = "e4e94f311eabbc8633a1e79908165fca26241b6b";
+        sha512 = "afacca00230d8633c931397c29c147e258bffe092b5d67db0fa7de57c97a768447973963156189d803fa88a682257c9998050c38fb6f6d6ec45e46d63bfa4b10";
       };
     }
     {
@@ -2694,7 +2702,7 @@
       path = fetchurl {
         name = "p_map___p_map_2.1.0.tgz";
         url  = "https://registry.yarnpkg.com/p-map/-/p-map-2.1.0.tgz";
-        sha1 = "310928feef9c9ecc65b68b17693018a665cea175";
+        sha512 = "cb76fc2a977c380378e388717c16c57e3d4563f463b5377cb73630854a8d617c747d7c76897e2668fe10afaaa120a6d05c8d36c132c075ae1f6146c36a04d417";
       };
     }
     {
@@ -2710,7 +2718,7 @@
       path = fetchurl {
         name = "p_try___p_try_2.2.0.tgz";
         url  = "https://registry.yarnpkg.com/p-try/-/p-try-2.2.0.tgz";
-        sha1 = "cb2868540e313d61de58fafbe35ce9004d5540e6";
+        sha512 = "4789cf0154c053407d0f7e7f1a4dee25fffb5d86d0732a2148a76f03121148d821165e1eef5855a069c1350cfd716697c4ed88d742930bede331dbefa0ac3a75";
       };
     }
     {
@@ -2718,7 +2726,7 @@
       path = fetchurl {
         name = "parent_module___parent_module_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/parent-module/-/parent-module-1.0.1.tgz";
-        sha1 = "691d2709e78c79fae3a156622452d00762caaaa2";
+        sha512 = "190d84591a5057cfe8f80c3c62ab5f6593df3515996246e2744f64e6ba65fe10b7bed1c705f1a6d887e2eaa595f9ca031a4ad42990311372e8b7991cb11961fa";
       };
     }
     {
@@ -2782,7 +2790,7 @@
       path = fetchurl {
         name = "path_parse___path_parse_1.0.6.tgz";
         url  = "https://registry.yarnpkg.com/path-parse/-/path-parse-1.0.6.tgz";
-        sha1 = "d62dbb5679405d72c4737ec58600e9ddcf06d24c";
+        sha512 = "19298e4f611b1eb20d05ff5247b08310bc2527c004364dd09fb3a290ae2715802edceb5edbe258355be4a401109b7fd32cd109143ff16498f3cb183728158ecf";
       };
     }
     {
@@ -2838,7 +2846,7 @@
       path = fetchurl {
         name = "pkg_dir___pkg_dir_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/pkg-dir/-/pkg-dir-3.0.0.tgz";
-        sha1 = "2749020f239ed990881b1f71210d51eb6523bea3";
+        sha512 = "fc4e7b018928790db9aa4c4c8f93c1395805f0a8aefe1edc612df4679f91ed66a208205f2eae7c648fdd49e68429bf565495799ffd37430acddc8796205965bf";
       };
     }
     {
@@ -2846,7 +2854,7 @@
       path = fetchurl {
         name = "please_upgrade_node___please_upgrade_node_3.2.0.tgz";
         url  = "https://registry.yarnpkg.com/please-upgrade-node/-/please-upgrade-node-3.2.0.tgz";
-        sha1 = "aeddd3f994c933e4ad98b99d9a556efa0e2fe942";
+        sha512 = "8104775a92203482b004c54b929314791dded7f135cb8d9ba834197ea97e90379777c08e61f33c3d00385facbb6bcbbd51af451e6b2bae68ab5b6bc7b38e615a";
       };
     }
     {
@@ -2854,7 +2862,7 @@
       path = fetchurl {
         name = "pluralize___pluralize_7.0.0.tgz";
         url  = "https://registry.yarnpkg.com/pluralize/-/pluralize-7.0.0.tgz";
-        sha1 = "298b89df8b93b0221dbf421ad2b1b1ea23fc6777";
+        sha512 = "01184139dcd2ddee3515b916fd75ab4c4b6e92aa8ba0ae7e67fe1478368bb925bedfd24f78582ce20086aacac91d5657d1f52bc7fff8385d0ad42506c25205a3";
       };
     }
     {
@@ -2878,7 +2886,7 @@
       path = fetchurl {
         name = "prettier_eslint_cli___prettier_eslint_cli_4.7.1.tgz";
         url  = "https://registry.yarnpkg.com/prettier-eslint-cli/-/prettier-eslint-cli-4.7.1.tgz";
-        sha1 = "3d103c494baa4e80b99ad53e2b9db7620101859f";
+        sha512 = "8506ec19a115cfdee804170a76c278ea486fd2438690cc96ad7cdc14e5d6e97f14b9eb59fe3d320c990d26051355ce8f5456dbcc15e4faa81de6fa2cf6acd73d";
       };
     }
     {
@@ -2886,7 +2894,7 @@
       path = fetchurl {
         name = "prettier_eslint___prettier_eslint_8.8.2.tgz";
         url  = "https://registry.yarnpkg.com/prettier-eslint/-/prettier-eslint-8.8.2.tgz";
-        sha1 = "fcb29a48ab4524e234680797fe70e9d136ccaf0b";
+        sha512 = "d94cc0a4fbb18b6c91a323255cc6b3811e94707f4328984d802be22306378b167d4c75924ab530c39be4899dc2e3c5afa45975335cbfa14eb775e4b2d69b9610";
       };
     }
     {
@@ -2894,7 +2902,7 @@
       path = fetchurl {
         name = "prettier___prettier_1.19.1.tgz";
         url  = "https://registry.yarnpkg.com/prettier/-/prettier-1.19.1.tgz";
-        sha1 = "f7d7f5ff8a9cd872a7be4ca142095956a60797cb";
+        sha512 = "b3b3e8c83bff208d4e6e042e9c26c1f4f74b99470165c9d639cc4387b3b437f5300c4b07caa916f90876f235be995b82771ee02c1d01a2d608d58eae23d8b27b";
       };
     }
     {
@@ -2902,7 +2910,7 @@
       path = fetchurl {
         name = "pretty_format___pretty_format_23.6.0.tgz";
         url  = "https://registry.yarnpkg.com/pretty-format/-/pretty-format-23.6.0.tgz";
-        sha1 = "5eaac8eeb6b33b987b7fe6097ea6a8a146ab5760";
+        sha512 = "cdff4d5753529432c38f2727c26ea1a4501308697f2b596dd11fc676400ad8ee4b37faf026807e321f77806263bade186e679c6df80b5951924c2af4130bef6f";
       };
     }
     {
@@ -2910,7 +2918,7 @@
       path = fetchurl {
         name = "process_nextick_args___process_nextick_args_2.0.1.tgz";
         url  = "https://registry.yarnpkg.com/process-nextick-args/-/process-nextick-args-2.0.1.tgz";
-        sha1 = "7820d9b16120cc55ca9ae7792680ae7dba6d7fe2";
+        sha512 = "de8b943a9421b60adb39ad7b27bfaec4e4e92136166863fbfc0868477f80fbfd5ef6c92bcde9468bf757cc4632bdbc6e6c417a5a7db2a6c7132a22891459f56a";
       };
     }
     {
@@ -2918,7 +2926,7 @@
       path = fetchurl {
         name = "progress___progress_2.0.3.tgz";
         url  = "https://registry.yarnpkg.com/progress/-/progress-2.0.3.tgz";
-        sha1 = "7e8cf8d8f5b8f239c1bc68beb4eb78567d572ef8";
+        sha512 = "ecf887b4b965e4b767288330d74d08fbcc495d1e605b6430598913ea226f6b46d78ad64a6bf5ccad26dd9a0debd979da89dcfd42e99dd153da32b66517d57db0";
       };
     }
     {
@@ -2926,7 +2934,7 @@
       path = fetchurl {
         name = "prop_types___prop_types_15.7.2.tgz";
         url  = "https://registry.yarnpkg.com/prop-types/-/prop-types-15.7.2.tgz";
-        sha1 = "52c41e75b8c87e72b9d9360e0206b99dcbffa6c5";
+        sha512 = "f1042291d1fbfff476beeac8252bad675b261d84dc2e945610e9479f37161e6058ace194cac2b04acac2f3d0428858f709badf27f9d715d25ea4e56b6351821d";
       };
     }
     {
@@ -2934,7 +2942,7 @@
       path = fetchurl {
         name = "property_expr___property_expr_1.5.1.tgz";
         url  = "https://registry.yarnpkg.com/property-expr/-/property-expr-1.5.1.tgz";
-        sha1 = "22e8706894a0c8e28d58735804f6ba3a3673314f";
+        sha512 = "086b9cd155131ad8692572f7eb2741ea39dbc8e7ffac01c5be656b2651fe460d03aaa2c540600fea121ac43fc6d0e0260493e15c31ee1098a0ae9d1ed30155ea";
       };
     }
     {
@@ -2950,7 +2958,7 @@
       path = fetchurl {
         name = "pump___pump_3.0.0.tgz";
         url  = "https://registry.yarnpkg.com/pump/-/pump-3.0.0.tgz";
-        sha1 = "b4a2116815bde2f4e1ea602354e8c75565107a64";
+        sha512 = "2f0672fa9dd216cd4fcad77f8d872de30a6fe3d1e2602a9df5195ce5955d93457ef18cefea34790659374d198f2f57edebd4f13f420c64627e58f154d81161c3";
       };
     }
     {
@@ -2958,7 +2966,7 @@
       path = fetchurl {
         name = "punycode___punycode_2.1.1.tgz";
         url  = "https://registry.yarnpkg.com/punycode/-/punycode-2.1.1.tgz";
-        sha1 = "b58b010ac40c22c5657616c8d2c2c02c7bf479ec";
+        sha512 = "5d1b118dd7fe8f99a5fb2ffa18a1cf65bac5ffca766206b424fb5da93218d977b9a2124f0fdb1a0c924b3efa7df8d481a6b56f7af7576726e78f672ff0e11dd0";
       };
     }
     {
@@ -2974,7 +2982,7 @@
       path = fetchurl {
         name = "ramda___ramda_0.26.1.tgz";
         url  = "https://registry.yarnpkg.com/ramda/-/ramda-0.26.1.tgz";
-        sha1 = "8d41351eb8111c55353617fc3bbffad8e4d35d06";
+        sha512 = "84b5a3a72ec49ec0c16f4a7e67707bacf8b71837911b966d888df7909853b7e39109ddfc01b0088c1ffdcd1214a1e4db13f0155f966453b9ba6f39ecbeb7fc79";
       };
     }
     {
@@ -2982,7 +2990,7 @@
       path = fetchurl {
         name = "react_is___react_is_16.13.1.tgz";
         url  = "https://registry.yarnpkg.com/react-is/-/react-is-16.13.1.tgz";
-        sha1 = "789729a4dc36de2999dc156dd6c1d9c18cea56a4";
+        sha512 = "db87baca71361fe38ab7892ab0ebcd77c901a55eb9ce8c5b038055b04381dc0455590922fc31f3694a02e4ab8e37f06271c0da0824d906e39c7d9b3bd2447c6d";
       };
     }
     {
@@ -3014,7 +3022,7 @@
       path = fetchurl {
         name = "readable_stream___readable_stream_2.3.7.tgz";
         url  = "https://registry.yarnpkg.com/readable-stream/-/readable-stream-2.3.7.tgz";
-        sha1 = "1eca1cf711aef814c04f62252a36a62f6cb23b57";
+        sha512 = "11b868f0ae2321b1c0c67bb18bba38d8ead9805fd94cd72c663ea744ac949a484b16af021c8b69fdfcba85066e6663ff9f7c99f550546e9e33cff997f219983f";
       };
     }
     {
@@ -3022,7 +3030,7 @@
       path = fetchurl {
         name = "regenerator_runtime___regenerator_runtime_0.11.1.tgz";
         url  = "https://registry.yarnpkg.com/regenerator-runtime/-/regenerator-runtime-0.11.1.tgz";
-        sha1 = "be05ad7f9bf7d22e056f9726cee5017fbf19e2e9";
+        sha512 = "320b86f79a228f47c2dd05775117f8576483606261267246aaf20881d10278e0c24fdf304960c027de124ae5696105284dc19420be8be32341ee3d431451d206";
       };
     }
     {
@@ -3030,7 +3038,7 @@
       path = fetchurl {
         name = "regenerator_runtime___regenerator_runtime_0.13.5.tgz";
         url  = "https://registry.yarnpkg.com/regenerator-runtime/-/regenerator-runtime-0.13.5.tgz";
-        sha1 = "d878a1d094b4306d10b9096484b33ebd55e26697";
+        sha512 = "652e70f02a4a1629d4ccec16ddcf37a0f7955e836cacbb1a0a82ed26f002947d77e63fd1efb46eca6862484ae19b694a7304822299af21649b0e421f02a29094";
       };
     }
     {
@@ -3038,7 +3046,7 @@
       path = fetchurl {
         name = "regex_not___regex_not_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/regex-not/-/regex-not-1.0.2.tgz";
-        sha1 = "1f4ece27e00b0b65e0247a6810e6a85d83a5752c";
+        sha512 = "27a4838d4803c508f936eb273ad745c43c0dffe1d6ca447c1842f072d27b99daa1732cb5c44738491147517bf14e9ebad586952808df44b67d702a92ead9f7d8";
       };
     }
     {
@@ -3046,7 +3054,7 @@
       path = fetchurl {
         name = "regexp.prototype.flags___regexp.prototype.flags_1.3.0.tgz";
         url  = "https://registry.yarnpkg.com/regexp.prototype.flags/-/regexp.prototype.flags-1.3.0.tgz";
-        sha1 = "7aba89b3c13a64509dabcf3ca8d9fbb9bdf5cb75";
+        sha512 = "dbe4340b983de753a5625273eb2bb9fccdf721cb0448b94b7ecc8868b25a1b8140dabe323fc32f54c25450ffdf541912a5b6db6654b98329db1162e2a6289789";
       };
     }
     {
@@ -3054,7 +3062,7 @@
       path = fetchurl {
         name = "regexpp___regexpp_1.1.0.tgz";
         url  = "https://registry.yarnpkg.com/regexpp/-/regexpp-1.1.0.tgz";
-        sha1 = "0e3516dd0b7904f413d2d4193dce4618c3a689ab";
+        sha512 = "2ce3f0f05a6075017d7ad58c6807c6fd646d848757246629e262762609ffda5a646e877d8cf9f4b7d52a37b03104e28d7f345b63255f81ced5938b7f3299d783";
       };
     }
     {
@@ -3062,7 +3070,7 @@
       path = fetchurl {
         name = "regexpp___regexpp_2.0.1.tgz";
         url  = "https://registry.yarnpkg.com/regexpp/-/regexpp-2.0.1.tgz";
-        sha1 = "8d19d31cf632482b589049f8281f93dbcba4d07f";
+        sha512 = "96fd0cebe4e40d59e2037683d448340d5a5f53f6e8a12bbb11ebf74c33bf99928705f563802193578b786eea691121180ed900ad814ec53256bfa4b90be89a37";
       };
     }
     {
@@ -3070,7 +3078,7 @@
       path = fetchurl {
         name = "repeat_element___repeat_element_1.1.3.tgz";
         url  = "https://registry.yarnpkg.com/repeat-element/-/repeat-element-1.1.3.tgz";
-        sha1 = "782e0d825c0c5a3bb39731f84efee6b742e6b1ce";
+        sha512 = "6a11aad199d5e66e57b592cc6febcfefa91c00ce6790baa4d25a6a02ea2348a1a042d9f87918b86591a6da8968db32851feb0cb166aa3825b576a0273abbbbda";
       };
     }
     {
@@ -3142,7 +3150,7 @@
       path = fetchurl {
         name = "resolve_from___resolve_from_4.0.0.tgz";
         url  = "https://registry.yarnpkg.com/resolve-from/-/resolve-from-4.0.0.tgz";
-        sha1 = "4abcd852ad32dd7baabfe9b40e00a36db5f392e6";
+        sha512 = "a5bfcc6265ecb40932b11171f2988d235b4614d408140def904dc6ab812e035745ea01e9ffebe066ab021896a9bf2f0ddd0fb8a3b170beab8f25c9d9ed1632e2";
       };
     }
     {
@@ -3158,7 +3166,7 @@
       path = fetchurl {
         name = "resolve___resolve_1.17.0.tgz";
         url  = "https://registry.yarnpkg.com/resolve/-/resolve-1.17.0.tgz";
-        sha1 = "b25941b54968231cc2d1bb76a79cb7f2c0bf8444";
+        sha512 = "89cfbb258895f158b6cb34061563a48990f967dcfb3b66619bd5cc693c5d244c4a6ac89e142afec9767f5a65ec7241e22a5d766abd32e978970f1de6e111e7d7";
       };
     }
     {
@@ -3174,7 +3182,7 @@
       path = fetchurl {
         name = "ret___ret_0.1.15.tgz";
         url  = "https://registry.yarnpkg.com/ret/-/ret-0.1.15.tgz";
-        sha1 = "b8a4825d5bdb1fc3f6f53c2bc33f81388681c7bc";
+        sha512 = "4d3958a5af8e2febcc30d1b6e314a5406109dc1fd1cc47d494b72dedbe46ff2b5abfec0fae9942a55305bb0cd76e479c26b6fa218a358856f44bdbf7efbe789a";
       };
     }
     {
@@ -3182,7 +3190,7 @@
       path = fetchurl {
         name = "rimraf___rimraf_2.6.3.tgz";
         url  = "https://registry.yarnpkg.com/rimraf/-/rimraf-2.6.3.tgz";
-        sha1 = "b2d104fe0d8fb27cf9e0a1cda8262dd3833c6cab";
+        sha512 = "9b0a9e5b95ec036a807a31b8ea061d10d6b15e3c7da2744d09f9fb2f476eb8fe210ae4c88bf40eecf0cad3b2897e9d5dfa2cd63ebcc4243712a816b439942b88";
       };
     }
     {
@@ -3190,7 +3198,7 @@
       path = fetchurl {
         name = "rimraf___rimraf_2.7.1.tgz";
         url  = "https://registry.yarnpkg.com/rimraf/-/rimraf-2.7.1.tgz";
-        sha1 = "35797f13a7fdadc566142c29d4f07ccad483e3ec";
+        sha512 = "b968db68a20add3d4e495a6dcd7ecd97a3ef437a801ad284b5546346e6b38df2f7071e5e238d3d5594aa80d0fee143679b32d574f8fd16a14934fa81645bdee3";
       };
     }
     {
@@ -3198,7 +3206,7 @@
       path = fetchurl {
         name = "run_async___run_async_2.4.1.tgz";
         url  = "https://registry.yarnpkg.com/run-async/-/run-async-2.4.1.tgz";
-        sha1 = "8440eccf99ea3e70bd409d49aab88e10c189a455";
+        sha512 = "b6f56756fd356fc73546b03a129ec9912b63f391aebff62b31cc2a6109f08ec012d9c4e698f181063023a425bb46b4a874d4a8136fea83d3b86dc78dbd4b8381";
       };
     }
     {
@@ -3206,7 +3214,7 @@
       path = fetchurl {
         name = "run_node___run_node_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/run-node/-/run-node-1.0.0.tgz";
-        sha1 = "46b50b946a2aa2d4947ae1d886e9856fd9cabe5e";
+        sha512 = "91cd76d130654379a28752d2cdd0095e8e319ff1964b679cd25dd2facc870d73fdb91af42404fc41dde674cbb28ea0b379992d80fdedaf2f7670481ff4d92cf0";
       };
     }
     {
@@ -3230,7 +3238,7 @@
       path = fetchurl {
         name = "rxjs___rxjs_5.5.12.tgz";
         url  = "https://registry.yarnpkg.com/rxjs/-/rxjs-5.5.12.tgz";
-        sha1 = "6fa61b8a77c3d793dbaf270bee2f43f652d741cc";
+        sha512 = "c71da2b672f9b016ea79e89580d3d5b904359c2f09a7659f349857587984956f589aba52f5456737384fdc41f71c5a9ec4ee53969f0685863e58472a71532f1b";
       };
     }
     {
@@ -3238,7 +3246,7 @@
       path = fetchurl {
         name = "rxjs___rxjs_6.5.5.tgz";
         url  = "https://registry.yarnpkg.com/rxjs/-/rxjs-6.5.5.tgz";
-        sha1 = "c5c884e3094c8cfee31bf27eb87e54ccfc87f9ec";
+        sha512 = "59f408fb582885d7f40da8bf05b9a4e4be48b47e6d62a9b7922d9ce4675684a8da9738e0f773776af163552b72659cfe036126f99c4a1f96cd821c3d51eca519";
       };
     }
     {
@@ -3246,7 +3254,7 @@
       path = fetchurl {
         name = "safe_buffer___safe_buffer_5.1.2.tgz";
         url  = "https://registry.yarnpkg.com/safe-buffer/-/safe-buffer-5.1.2.tgz";
-        sha1 = "991ec69d296e0313747d59bdfd2b745c35f8828d";
+        sha512 = "19dd94641243917958ec66c9c5fb04f3f9ef2a45045351b7f1cd6c88de903fa6bd3d3f4c98707c1a7a6c71298c252a05f0b388aedf2e77fc0fb688f2b381bafa";
       };
     }
     {
@@ -3262,7 +3270,7 @@
       path = fetchurl {
         name = "safer_buffer___safer_buffer_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/safer-buffer/-/safer-buffer-2.1.2.tgz";
-        sha1 = "44fa161b0187b9549dd84bb91802f9bd8385cd6a";
+        sha512 = "619a372bcd920fb462ca2d04d4440fa232f3ee4a5ea6749023d2323db1c78355d75debdbe5d248eeda72376003c467106c71bbbdcc911e4d1c6f0a9c42b894b6";
       };
     }
     {
@@ -3278,7 +3286,7 @@
       path = fetchurl {
         name = "semver___semver_5.7.1.tgz";
         url  = "https://registry.yarnpkg.com/semver/-/semver-5.7.1.tgz";
-        sha1 = "a954f931aeba508d307bbf069eff0c01c96116f7";
+        sha512 = "b1ab9a0dffcf65d560acb4cd60746da576b589188a71a79b88a435049769425587da50af7b141d5f9e6c9cf1722bb433a6e76a6c2234a9715f39ab0777234319";
       };
     }
     {
@@ -3286,7 +3294,7 @@
       path = fetchurl {
         name = "semver___semver_5.5.0.tgz";
         url  = "https://registry.yarnpkg.com/semver/-/semver-5.5.0.tgz";
-        sha1 = "dc4bbc7a6ca9d916dee5d43516f0092b58f7b8ab";
+        sha512 = "e12277766d160305b2fcd55e8a8661e409ed91d26858ac47c5c9b23fadb67ce9201dae33dd1d137412480883726920c4eae37055cf2066bf998a7c19007e3120";
       };
     }
     {
@@ -3302,7 +3310,7 @@
       path = fetchurl {
         name = "set_value___set_value_2.0.1.tgz";
         url  = "https://registry.yarnpkg.com/set-value/-/set-value-2.0.1.tgz";
-        sha1 = "a18d40530e6f07de4228c7defe4227af8cad005b";
+        sha512 = "2711dcd7078237af30458d1f842a17a722b9e66fd73c769f3a62b85160fb9b6088d7818c705ca9b78c3fd3e355e5ffd931bcb617a4b6c3003b7e0ca787d8164b";
       };
     }
     {
@@ -3326,7 +3334,7 @@
       path = fetchurl {
         name = "side_channel___side_channel_1.0.2.tgz";
         url  = "https://registry.yarnpkg.com/side-channel/-/side-channel-1.0.2.tgz";
-        sha1 = "df5d1abadb4e4bf4af1cd8852bf132d2f7876947";
+        sha512 = "eeb2fd6253c783b02771e6b54bde8f6bcfd059be01b572ff4d9bd2e81f1715eb4605eba102c7e652ca4ae83a2405e67ae3e2a3f5308d443ff7d29573d41bd034";
       };
     }
     {
@@ -3334,7 +3342,7 @@
       path = fetchurl {
         name = "signal_exit___signal_exit_3.0.3.tgz";
         url  = "https://registry.yarnpkg.com/signal-exit/-/signal-exit-3.0.3.tgz";
-        sha1 = "a1410c2edd8f077b08b4e253c8eacfcaf057461c";
+        sha512 = "554278f450bc5353b1c192f121b4d3ac3bcb9dfffa4c383165c2bcc3147ccecd77c69c7bc5b1bad2774196136b162d8432e151a1e0e824eef0b6148bab8d848c";
       };
     }
     {
@@ -3342,7 +3350,7 @@
       path = fetchurl {
         name = "simple_git___simple_git_1.132.0.tgz";
         url  = "https://registry.yarnpkg.com/simple-git/-/simple-git-1.132.0.tgz";
-        sha1 = "53ac4c5ec9e74e37c2fd461e23309f22fcdf09b1";
+        sha512 = "c5ab879b562a093a26d6c0bd78e8dfab7ffd44a89403d88f9f105bad8d8374bf25e000ccbb48e33399799698503f961636a00bd9a5c2fce7ae43beaf1ed5b97e";
       };
     }
     {
@@ -3350,7 +3358,7 @@
       path = fetchurl {
         name = "slash___slash_2.0.0.tgz";
         url  = "https://registry.yarnpkg.com/slash/-/slash-2.0.0.tgz";
-        sha1 = "de552851a1759df3a8f206535442f5ec4ddeab44";
+        sha512 = "6582a1dd6876cf53e91175abd0ca52059d15ea66470107d87afb6d3b5d5ce7509a5a319369a762299fb056dd4f6cc943579aa1305b25a5909e9a1c0e2bb0bcf4";
       };
     }
     {
@@ -3366,7 +3374,7 @@
       path = fetchurl {
         name = "slice_ansi___slice_ansi_1.0.0.tgz";
         url  = "https://registry.yarnpkg.com/slice-ansi/-/slice-ansi-1.0.0.tgz";
-        sha1 = "044f1a49d8842ff307aad6b505ed178bd950134d";
+        sha512 = "3ceab104ae8b6f7abab34e3b0ff5ec0d534f9c5f4397c2526aa7bd87d954465d0e74dab2fee8c3ace8881edb2a5cc19b5964c8a2647300c693c9ac0053ffd17a";
       };
     }
     {
@@ -3374,7 +3382,7 @@
       path = fetchurl {
         name = "slice_ansi___slice_ansi_2.1.0.tgz";
         url  = "https://registry.yarnpkg.com/slice-ansi/-/slice-ansi-2.1.0.tgz";
-        sha1 = "cacd7693461a637a5788d92a7dd4fba068e81636";
+        sha512 = "42ef950b713060b95d29ad5f0b1baebd42ef48938a12093da62f1d65e0952bb4ea05f50d4c7e2c1649388e88fc69f5527c062026848e7ad8f1f5058e279998a1";
       };
     }
     {
@@ -3382,7 +3390,7 @@
       path = fetchurl {
         name = "snapdragon_node___snapdragon_node_2.1.1.tgz";
         url  = "https://registry.yarnpkg.com/snapdragon-node/-/snapdragon-node-2.1.1.tgz";
-        sha1 = "6c175f86ff14bdb0724563e8f3c1b021a286853b";
+        sha512 = "3b6ee5e3168c62dfd1490e53477be9582001e4a6ff73321ca9414e33f0b87d870b9db6547353e48d300c8e87f6a4159a493c0e51deaa5077051951a3eda2309f";
       };
     }
     {
@@ -3390,7 +3398,7 @@
       path = fetchurl {
         name = "snapdragon_util___snapdragon_util_3.0.1.tgz";
         url  = "https://registry.yarnpkg.com/snapdragon-util/-/snapdragon-util-3.0.1.tgz";
-        sha1 = "f956479486f2acd79700693f6f7b805e45ab56e2";
+        sha512 = "99b2a431d40ab235f80402f86d16138f6d5e74e7fc70ded71dd6142447be667f7d85511870cbca3dcb7522a35eefe0193e2ae7f01083390047419927aa62a565";
       };
     }
     {
@@ -3398,7 +3406,7 @@
       path = fetchurl {
         name = "snapdragon___snapdragon_0.8.2.tgz";
         url  = "https://registry.yarnpkg.com/snapdragon/-/snapdragon-0.8.2.tgz";
-        sha1 = "64922e7c565b0e14204ba1aa7d6964278d25182d";
+        sha512 = "16dc8e9d637fc021d355738cc2f4afdba77e928e6f5a52030face8509ecb5bcbe1f99042f107658ef7913fe72b36bb41c22a04516cbfe1d32d6c18c0e22a0d96";
       };
     }
     {
@@ -3406,7 +3414,7 @@
       path = fetchurl {
         name = "source_map_resolve___source_map_resolve_0.5.3.tgz";
         url  = "https://registry.yarnpkg.com/source-map-resolve/-/source-map-resolve-0.5.3.tgz";
-        sha1 = "190866bece7553e1f8f267a2ee82c606b5509a1a";
+        sha512 = "1edcfe467b175a4e7e3f6b25c79261dd0ebabe1423d429659b4cef9da63df3e345c7e0efd8217f7f93bfb7cc7e29a35dadd200b2bb8dce887f2a989a95ba809f";
       };
     }
     {
@@ -3430,7 +3438,7 @@
       path = fetchurl {
         name = "spdx_correct___spdx_correct_3.1.0.tgz";
         url  = "https://registry.yarnpkg.com/spdx-correct/-/spdx-correct-3.1.0.tgz";
-        sha1 = "fb83e504445268f154b074e218c87c003cd31df4";
+        sha512 = "96bd8464272d0b604d47b8fb5b32761690f39f1932d6c8dfc6fbd8132cf13726fa9595c7383984a09785bb826ea589647e16b5299a49ca8aa227ba60035aaaf1";
       };
     }
     {
@@ -3438,7 +3446,7 @@
       path = fetchurl {
         name = "spdx_exceptions___spdx_exceptions_2.3.0.tgz";
         url  = "https://registry.yarnpkg.com/spdx-exceptions/-/spdx-exceptions-2.3.0.tgz";
-        sha1 = "3f28ce1a77a00372683eade4a433183527a2163d";
+        sha512 = "fed4eb60e0bb3cf2359d4020c77e21529a97bb2246f834c72539c850b1b8ac3ca08b8c6efed7e09aad5ed5c211c11cf0660a3834bc928beae270b919930e22e4";
       };
     }
     {
@@ -3446,7 +3454,7 @@
       path = fetchurl {
         name = "spdx_expression_parse___spdx_expression_parse_3.0.1.tgz";
         url  = "https://registry.yarnpkg.com/spdx-expression-parse/-/spdx-expression-parse-3.0.1.tgz";
-        sha1 = "cf70f50482eefdc98e3ce0a6833e4a53ceeba679";
+        sha512 = "71ba87ba7b105a724d13a2a155232c31e1f91ff2fd129ca66f3a93437b8bc0d08b675438f35a166a87ea1fb9cee95d3bc655f063a3e141d43621e756c7f64ae1";
       };
     }
     {
@@ -3454,7 +3462,7 @@
       path = fetchurl {
         name = "spdx_license_ids___spdx_license_ids_3.0.5.tgz";
         url  = "https://registry.yarnpkg.com/spdx-license-ids/-/spdx-license-ids-3.0.5.tgz";
-        sha1 = "3694b5804567a458d3c8045842a6358632f62654";
+        sha512 = "27e156cd9a329c91171a9855212f97121de41528d95ffd62f6014169641c07efed9a97b6a94b12040069731ab19c0c45762505120017d5b8d8190bc8666a33f5";
       };
     }
     {
@@ -3462,7 +3470,7 @@
       path = fetchurl {
         name = "split_string___split_string_3.1.0.tgz";
         url  = "https://registry.yarnpkg.com/split-string/-/split-string-3.1.0.tgz";
-        sha1 = "7cb09dda3a86585705c64b39a6466038682e8fe2";
+        sha512 = "3733558490d8a7071e5558a2f3f1eee8329f0f61be36b407952fd5fea82fefadc462e755c0470c40dc5dda587ed15ad40725cdfe826497982b3a1616bd05188b";
       };
     }
     {
@@ -3473,12 +3481,20 @@
         sha1 = "04e6926f662895354f3dd015203633b857297e2c";
       };
     }
+    {
+      name = "ssri___ssri_10.0.0.tgz";
+      path = fetchurl {
+        name = "ssri___ssri_10.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/ssri/-/ssri-10.0.0.tgz";
+        sha512 = "eb882118ea6a5b493e8e1ee6e639dd0467551283e2916c0642604d37992cea3c9448cca6cc70d39673473afce9fba3261ce963af6328914cef464b274f01b423";
+      };
+    }
     {
       name = "staged_git_files___staged_git_files_1.1.2.tgz";
       path = fetchurl {
         name = "staged_git_files___staged_git_files_1.1.2.tgz";
         url  = "https://registry.yarnpkg.com/staged-git-files/-/staged-git-files-1.1.2.tgz";
-        sha1 = "4326d33886dc9ecfa29a6193bf511ba90a46454b";
+        sha512 = "d04cab93ab975bab60f4f624862fd5fc9e331e9df768dca2da13829a114ba8b4c885b82a5a7e63952cc8f8853456aad9abaf836c771a6d097f58fe8fdc11b440";
       };
     }
     {
@@ -3510,7 +3526,7 @@
       path = fetchurl {
         name = "string_width___string_width_2.1.1.tgz";
         url  = "https://registry.yarnpkg.com/string-width/-/string-width-2.1.1.tgz";
-        sha1 = "ab93f27a8dc13d28cac815c462143a6d9012ae9e";
+        sha512 = "9cea87e7d75e0aaf52447971ab5030f39267b78c3a2af2caa9656293aa00f599255cb3483a5aa0e05db2ad3d4c55a4e302abd5c1d7de67bc3b682bc90fbba093";
       };
     }
     {
@@ -3518,7 +3534,7 @@
       path = fetchurl {
         name = "string_width___string_width_3.1.0.tgz";
         url  = "https://registry.yarnpkg.com/string-width/-/string-width-3.1.0.tgz";
-        sha1 = "22767be21b62af1081574306f69ac51b62203961";
+        sha512 = "bda7dcbfa2a3559292833d3aa0cfc7e860c1ac0b73f2f76141a9068c522f36b1c0eb2dc7085d422272f2f902eaf1d4c93d0d5bf8a0d4a8315cb647515b8e1ed7";
       };
     }
     {
@@ -3526,7 +3542,7 @@
       path = fetchurl {
         name = "string.prototype.matchall___string.prototype.matchall_4.0.2.tgz";
         url  = "https://registry.yarnpkg.com/string.prototype.matchall/-/string.prototype.matchall-4.0.2.tgz";
-        sha1 = "48bb510326fb9fdeb6a33ceaa81a6ea04ef7648e";
+        sha512 = "37f8e9e8ee5f31ff68b34254dc4ef64217f9f7445245953fba782c2ffa8951855336fee14c6d0ffdd6cf8f120d54df63a6c72ede7cd8c0a1125373f7458e6d3a";
       };
     }
     {
@@ -3534,7 +3550,7 @@
       path = fetchurl {
         name = "string.prototype.trimend___string.prototype.trimend_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/string.prototype.trimend/-/string.prototype.trimend-1.0.1.tgz";
-        sha1 = "85812a6b847ac002270f5808146064c995fb6913";
+        sha512 = "2d13f1154693b69a98b1378d29a14ec374786f123358e9db43cdfb41f072968f23231b5c6cafc0fec315ed0f8e015fef5a8fbbb36e69384d742984a36923b4ea";
       };
     }
     {
@@ -3542,7 +3558,7 @@
       path = fetchurl {
         name = "string.prototype.trimleft___string.prototype.trimleft_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/string.prototype.trimleft/-/string.prototype.trimleft-2.1.2.tgz";
-        sha1 = "4408aa2e5d6ddd0c9a80739b087fbc067c03b3cc";
+        sha512 = "802034b736b5241beaaf76df0081491aa7dd453c8f69ef36f8a4e79b77280d791937dc27b96dc78c680ddfce83ee17efe421d0602234db6feb24f565a97c874b";
       };
     }
     {
@@ -3550,7 +3566,7 @@
       path = fetchurl {
         name = "string.prototype.trimright___string.prototype.trimright_2.1.2.tgz";
         url  = "https://registry.yarnpkg.com/string.prototype.trimright/-/string.prototype.trimright-2.1.2.tgz";
-        sha1 = "c76f1cef30f21bbad8afeb8db1511496cfb0f2a3";
+        sha512 = "64d450eec6372aba136988d14ba11b362887ace9238a12fd69013ff207d0e03b400bf6840511c525ae383a6a16c461aa5ee2657ca9195b859c5c4ac6afef5916";
       };
     }
     {
@@ -3558,7 +3574,7 @@
       path = fetchurl {
         name = "string.prototype.trimstart___string.prototype.trimstart_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/string.prototype.trimstart/-/string.prototype.trimstart-1.0.1.tgz";
-        sha1 = "14af6d9f34b053f7cfc89b72f8f2ee14b9039a54";
+        sha512 = "5f1667f90a6fac123514e720e9d229c543e05823ee357bcc0fbd9a69169442fd5e0f87bf432f22fe11537b4054983eb4a7f400e9b8756af9ae3d37cd8ea55647";
       };
     }
     {
@@ -3566,7 +3582,7 @@
       path = fetchurl {
         name = "string_decoder___string_decoder_1.1.1.tgz";
         url  = "https://registry.yarnpkg.com/string_decoder/-/string_decoder-1.1.1.tgz";
-        sha1 = "9cf1611ba62685d7030ae9e4ba34149c3af03fc8";
+        sha512 = "9ff4a19ef0e2e851db6d57ef8aba3e5a88e2173bfeb3c30f30705ccd578f7d4a4324bc282d3d21b759786300426e2f29240bde104767907c8fc933ff9b345fc2";
       };
     }
     {
@@ -3574,7 +3590,7 @@
       path = fetchurl {
         name = "stringify_object___stringify_object_3.3.0.tgz";
         url  = "https://registry.yarnpkg.com/stringify-object/-/stringify-object-3.3.0.tgz";
-        sha1 = "703065aefca19300d3ce88af4f5b3956d7556629";
+        sha512 = "ac7aa2161d5e96a090f563cb202f08d10fe0ff08f927578c932a220fa7a8400a561cfd05b652bbaea9e199a6cbe55518f4940272ac30be539a4aebad7a4832af";
       };
     }
     {
@@ -3598,7 +3614,7 @@
       path = fetchurl {
         name = "strip_ansi___strip_ansi_5.2.0.tgz";
         url  = "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-5.2.0.tgz";
-        sha1 = "8c9a536feb6afc962bdfa5b104a5091c1ad9c0ae";
+        sha512 = "0ee46cd6029b06ab0c288665adf7f096e83c30791c9e98ece553e62f53c087e980df45340d3a2d7c3674776514b17a4f98f98c309e96efbdcc680dc9fa56e258";
       };
     }
     {
@@ -3646,7 +3662,7 @@
       path = fetchurl {
         name = "supports_color___supports_color_5.5.0.tgz";
         url  = "https://registry.yarnpkg.com/supports-color/-/supports-color-5.5.0.tgz";
-        sha1 = "e2e69a44ac8772f78a1ec0b35b689df6530efc8f";
+        sha512 = "423563c1d5c8b78d3c308880a825f8a142ac814d84a801b3b363e9926e1a4186e39be644584716e127c5353af8b8c35999ad1ecb87f99602eb901d1a5f440ca3";
       };
     }
     {
@@ -3662,7 +3678,7 @@
       path = fetchurl {
         name = "symbol_observable___symbol_observable_1.2.0.tgz";
         url  = "https://registry.yarnpkg.com/symbol-observable/-/symbol-observable-1.2.0.tgz";
-        sha1 = "c22688aed4eab3cdc2dfeacbb561660560a00804";
+        sha512 = "7bdd349ccf1146d1a1955dfa286114f64eb92b798f6f5595ef439d8dfc651b6100b8cd67a22fc4fc1696fee3212fb6cf12cb0af10579eef3777ac8b18d4bdc5d";
       };
     }
     {
@@ -3670,7 +3686,7 @@
       path = fetchurl {
         name = "synchronous_promise___synchronous_promise_2.0.12.tgz";
         url  = "https://registry.yarnpkg.com/synchronous-promise/-/synchronous-promise-2.0.12.tgz";
-        sha1 = "219934f23c19c9aa716276cf2e1f8d4e5b04d07f";
+        sha512 = "ac80c98879882b4dad5d4f9e5b5bfa6bbacd20888c2e6e49505e548f67d3ea82d2ba583b58d0d5a2abe462a905a09cdfe2fda09932e9a6fcde81da3d47eee1d5";
       };
     }
     {
@@ -3678,7 +3694,7 @@
       path = fetchurl {
         name = "table___table_4.0.2.tgz";
         url  = "https://registry.yarnpkg.com/table/-/table-4.0.2.tgz";
-        sha1 = "a33447375391e766ad34d3486e6e2aedc84d2e36";
+        sha512 = "51490400f7521b1b51a6257da3327970c4ed622ab3ecd8b5386a8b5d10b29ebbf376d475a7e71f3967b64492f0bd41bc84d6a769246379c22ac0e8ea79ab43b0";
       };
     }
     {
@@ -3686,7 +3702,7 @@
       path = fetchurl {
         name = "table___table_5.4.6.tgz";
         url  = "https://registry.yarnpkg.com/table/-/table-5.4.6.tgz";
-        sha1 = "1292d19500ce3f86053b05f0e8e7e4a3bb21079e";
+        sha512 = "c2611cf26e1f8e7a1be20b79ae2151b53bbfebee2b49ed764e90042cd4aa1cc7c5dc8aa703e087dfb51233afd8477a9166fedee7a900100b5dea72996b17b452";
       };
     }
     {
@@ -3710,7 +3726,7 @@
       path = fetchurl {
         name = "tmp___tmp_0.0.33.tgz";
         url  = "https://registry.yarnpkg.com/tmp/-/tmp-0.0.33.tgz";
-        sha1 = "6d34335889768d21b2bcda0aa277ced3b1bfadf9";
+        sha512 = "8d10899688ca9d9dda75db533a3748aa846e3c4281bcd5dc198ab33bacd6657f0a7ca1299c66398df820250dc48cabaef03e1b251af4cbe7182459986c89971b";
       };
     }
     {
@@ -3742,7 +3758,7 @@
       path = fetchurl {
         name = "to_regex___to_regex_3.0.2.tgz";
         url  = "https://registry.yarnpkg.com/to-regex/-/to-regex-3.0.2.tgz";
-        sha1 = "13cfdd9b336552f30b51f33a8ae1b42a7a7599ce";
+        sha512 = "156b6578d02d67f2a2daab6a7a3d825d339ac8e1fd6c70d017e438f15a56c835e36d8c40e18cfc883077d735ce05494e1c72a27436ea195ad352f40c3e604607";
       };
     }
     {
@@ -3758,7 +3774,7 @@
       path = fetchurl {
         name = "tslib___tslib_1.13.0.tgz";
         url  = "https://registry.yarnpkg.com/tslib/-/tslib-1.13.0.tgz";
-        sha1 = "c881e13cc7015894ed914862d276436fa9a47043";
+        sha512 = "8bfe834232fc5dfddb7b82bf13a5a0a5e927e506ac975baccb0fbe740037e547b9a2b127eb9548c4e03e62f34d97d1d5deabfbd13ec23708ce0c766b2f0bddd5";
       };
     }
     {
@@ -3782,7 +3798,7 @@
       path = fetchurl {
         name = "typescript_eslint_parser___typescript_eslint_parser_16.0.1.tgz";
         url  = "https://registry.yarnpkg.com/typescript-eslint-parser/-/typescript-eslint-parser-16.0.1.tgz";
-        sha1 = "b40681c7043b222b9772748b700a000b241c031b";
+        sha512 = "20a6b02d3bb8036c4ddda37f70f2f1bd9d1b87164720b183293656bd6349dec2cd849dcf8df3040d0991d953297513eb99639a7605974708cb073480f001ac69";
       };
     }
     {
@@ -3790,7 +3806,7 @@
       path = fetchurl {
         name = "typescript___typescript_2.9.2.tgz";
         url  = "https://registry.yarnpkg.com/typescript/-/typescript-2.9.2.tgz";
-        sha1 = "1cbf61d05d6b96269244eb6a3bce4bd914e0f00c";
+        sha512 = "1abe29ea714d6a8b9f44863834c76941136683154818cb3815cbbfba37589379c066a93bb2ea73044f62766bdf648947fc2ba3fff76f8bed35f6a12e7bd955d3";
       };
     }
     {
@@ -3798,7 +3814,7 @@
       path = fetchurl {
         name = "union_value___union_value_1.0.1.tgz";
         url  = "https://registry.yarnpkg.com/union-value/-/union-value-1.0.1.tgz";
-        sha1 = "0b6fe7b835aecda61c6ea4d4f02c14221e109847";
+        sha512 = "b497d79b131e5989dccc256ced7004bc857b89ea6900b7727a958c90793072246966b686ff1c13facd8937cfa9af5fbc8c245ff34145cefafe32941e7a81785e";
       };
     }
     {
@@ -3814,7 +3830,7 @@
       path = fetchurl {
         name = "uri_js___uri_js_4.2.2.tgz";
         url  = "https://registry.yarnpkg.com/uri-js/-/uri-js-4.2.2.tgz";
-        sha1 = "94c540e1ff772956e2299507c010aea6c8838eb0";
+        sha512 = "298f45ae68abaa5f755f64208ebcb459de18f984ddadd661792f13170be46cb59ffc6e4a3490c287aa4a2f939972d116e3ed0169ae6274ad9942e10b4703f39d";
       };
     }
     {
@@ -3830,7 +3846,7 @@
       path = fetchurl {
         name = "use___use_3.1.1.tgz";
         url  = "https://registry.yarnpkg.com/use/-/use-3.1.1.tgz";
-        sha1 = "d50c8cac79a19fbc20f2911f56eb973f4e10070f";
+        sha512 = "73011255794edeeae5f585a5156fd303d72c842121b6eec8289fe9e6ca09fe01a98fbbdbbc5ac063f7888a843a0f0db72a3661620888a3c1ceb359d0dafaffa1";
       };
     }
     {
@@ -3846,7 +3862,7 @@
       path = fetchurl {
         name = "validate_npm_package_license___validate_npm_package_license_3.0.4.tgz";
         url  = "https://registry.yarnpkg.com/validate-npm-package-license/-/validate-npm-package-license-3.0.4.tgz";
-        sha1 = "fc91f6b9c7ba15c857f4cb2c5defeec39d4f410a";
+        sha512 = "0e92a6d948bfc4deff1d0282b69671a11581859f59d24aadca01bc5c280d43c6650e7c6e4265a18f9eba8fc7cde02bb7fc999b86c0e8edf70026ae2cf61dbb13";
       };
     }
     {
@@ -3854,7 +3870,7 @@
       path = fetchurl {
         name = "vue_eslint_parser___vue_eslint_parser_2.0.3.tgz";
         url  = "https://registry.yarnpkg.com/vue-eslint-parser/-/vue-eslint-parser-2.0.3.tgz";
-        sha1 = "c268c96c6d94cfe3d938a5f7593959b0ca3360d1";
+        sha512 = "65ecdc53bd4ec26f38c5517a81fbab05050683c590f96646c600c442ed481c5059371ec11598372f5c87c6b08134dc1bc05b44d46baf7c928cb5be97bb073f07";
       };
     }
     {
@@ -3870,7 +3886,7 @@
       path = fetchurl {
         name = "which___which_1.3.1.tgz";
         url  = "https://registry.yarnpkg.com/which/-/which-1.3.1.tgz";
-        sha1 = "a45043d54f5805316da8d62f9f50918d3da70b0a";
+        sha512 = "1f125d616ab53132106c9de7c3472ab2c1e84cd536ebb2a5ac3b866755989710d2b54b4a52139a266875d76fd36661f1c547ee26a3d748e9bbb43c9ab3439221";
       };
     }
     {
@@ -3878,7 +3894,7 @@
       path = fetchurl {
         name = "word_wrap___word_wrap_1.2.3.tgz";
         url  = "https://registry.yarnpkg.com/word-wrap/-/word-wrap-1.2.3.tgz";
-        sha1 = "610636f6b1f703891bd34771ccb17fb93b47079c";
+        sha512 = "1f3fe6acdc22b4d461fc7500b4cfd54ffe551feca00fa0d5ee660a640b473ab6ecf14ee5bcf4bac5fec424a305d2e5b52890a5d07ef4d60dd91aeb3e9ae139bd";
       };
     }
     {
@@ -3910,7 +3926,7 @@
       path = fetchurl {
         name = "write___write_1.0.3.tgz";
         url  = "https://registry.yarnpkg.com/write/-/write-1.0.3.tgz";
-        sha1 = "0800e14523b923a387e415123c865616aae0f5c3";
+        sha512 = "fe583bd07023b6452058f559859726f93e2190bf196eda759c534e9f7951af19e5bf9d12441bfb711ed1a91f8632c7778545f2f61581a380874db15370e6308a";
       };
     }
     {
@@ -3926,7 +3942,7 @@
       path = fetchurl {
         name = "xregexp___xregexp_4.3.0.tgz";
         url  = "https://registry.yarnpkg.com/xregexp/-/xregexp-4.3.0.tgz";
-        sha1 = "7e92e73d9174a99a59743f67a4ce879a04b5ae50";
+        sha512 = "ee35c32055e1e7227fa2b3e7e125e3b95ad65a88b80abf237d5d5e1eff428b12926d4fa36389b17eb07002e0efba93cd2a931463e15e22ab15c3f24b4fdf81f2";
       };
     }
     {
@@ -3945,12 +3961,20 @@
         sha1 = "1c11f9218f076089a47dd512f93c6699a6a81d52";
       };
     }
+    {
+      name = "yallist___yallist_4.0.0.tgz";
+      path = fetchurl {
+        name = "yallist___yallist_4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/yallist/-/yallist-4.0.0.tgz";
+        sha512 = "df074689d672ab93c1d3ce172c44b94e9392440df08d7025216321ba6da445cbffe354a7d9e990d1dc9c416e2e6572de8f02af83a12cbdb76554bf8560472dec";
+      };
+    }
     {
       name = "yargs_parser___yargs_parser_8.1.0.tgz";
       path = fetchurl {
         name = "yargs_parser___yargs_parser_8.1.0.tgz";
         url  = "https://registry.yarnpkg.com/yargs-parser/-/yargs-parser-8.1.0.tgz";
-        sha1 = "f1376a33b6629a5d063782944da732631e966950";
+        sha512 = "c8ffba42a37c066ae05b68202ed4db76b3b204d488ef305ae08ca49a2579475c25d4958dc50bd684c7cc766cc862d294ee83f738e22763fb65da8bf70438e725";
       };
     }
     {
@@ -3958,7 +3982,7 @@
       path = fetchurl {
         name = "yargs___yargs_10.0.3.tgz";
         url  = "https://registry.yarnpkg.com/yargs/-/yargs-10.0.3.tgz";
-        sha1 = "6542debd9080ad517ec5048fb454efe9e4d4aaae";
+        sha512 = "0ea06943c340517e06c8f3ff8a30c61ec2726b8b58a8b42b8cfafde4736caf56302f7f9d6827ef07083bfa0202e88749851da401387785beb5be3ccc584b6377";
       };
     }
     {
@@ -3966,7 +3990,7 @@
       path = fetchurl {
         name = "yup___yup_0.27.0.tgz";
         url  = "https://registry.yarnpkg.com/yup/-/yup-0.27.0.tgz";
-        sha1 = "f8cb198c8e7dd2124beddc2457571329096b06e7";
+        sha512 = "bf5c859c4e3ebbdcdae36806fdbff4f3513bb8d5bd9948f7aad9267a52db5b960f44e673487fca514c89bbd5adf2fc4525c4fda2d2ff799a294b460ad4be723d";
       };
     }
   ];
