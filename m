From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/46] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 24 Mar 2022 17:37:02 +0000
Message-ID: <165661.patch.042b86f5b170@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/042b86f5b170f16a0f1018714a7286332ab1909f
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/chacha/cstruct-610.patch    | 56 +++++++++++++++++
 .../ocaml-modules/chacha/default.nix          |  6 ++
 .../ocaml-modules/cstruct/async.nix           |  3 +-
 .../ocaml-modules/cstruct/default.nix         | 17 +++---
 .../ocaml-modules/hacl_x25519/default.nix     |  5 +-
 .../mirage-block-ramdisk/default.nix          |  2 +
 .../ocaml-modules/nocrypto/default.nix        | 60 +++++++++++++++++++
 .../ocaml-modules/noise/default.nix           | 21 +++++++
 .../ocaml-modules/wodan/default.nix           |  7 +++
 9 files changed, 166 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/chacha/cstruct-610.patch

diff --git a/pkgs/development/ocaml-modules/chacha/cstruct-610.patch b/pkgs/development/ocaml-modules/chacha/cstruct-610.patch
new file mode 100644
index 000000000000..61c0ccb5a7fd
--- /dev/null
+++ b/pkgs/development/ocaml-modules/chacha/cstruct-610.patch
@@ -0,0 +1,56 @@
+From fbe4a0a808226229728a68f278adf370251196fd Mon Sep 17 00:00:00 2001
+From: Hannes Mehnert <hannes@mehnert.org>
+Date: Thu, 31 Mar 2022 14:25:43 +0200
+Subject: [PATCH] use Cstruct.length instead of deprecated Cstruct.len
+
+---
+ src/chacha.ml      | 10 +++++-----
+ src/chacha_core.ml |  2 +-
+ 2 files changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/src/chacha.ml b/src/chacha.ml
+index 1f2e198..2e638ca 100644
+--- a/src/chacha.ml
++++ b/src/chacha.ml
+@@ -7,10 +7,10 @@ type t = {
+ }
+ 
+ let expand key nonce =
+-  if Cs.len nonce <> 8 then invalid_arg "nonce must be 8 byte long"
++  if Cs.length nonce <> 8 then invalid_arg "nonce must be 8 byte long"
+   else
+     let s, k0, k1 =
+-      match Cs.len key with
++      match Cs.length key with
+       | 32 ->
+           let k0, k1 = Cs.split key 16 in
+           ("expand 32-byte k", k0, k1)
+@@ -39,12 +39,12 @@ let hash state =
+     Cs.LE.set_uint32 state.state 52 nonce
+ 
+ let encrypt input state =
+-  let l = Cs.len input in
++  let l = Cs.length input in
+   let output = Cs.create l in
+   let i = ref 0 in
+   while !i < l do
+-    if Cs.len state.buffer = 0 then hash state ;
+-    let count = min (Cs.len state.buffer) (l - !i) in
++    if Cs.length state.buffer = 0 then hash state ;
++    let count = min (Cs.length state.buffer) (l - !i) in
+     let buffer = Cs.create count in
+     Cs.blit input !i buffer 0 count ;
+     Mirage_crypto.Uncommon.Cs.xor_into state.buffer buffer count ;
+diff --git a/src/chacha_core.ml b/src/chacha_core.ml
+index dc469f0..0273e0d 100644
+--- a/src/chacha_core.ml
++++ b/src/chacha_core.ml
+@@ -6,7 +6,7 @@ end
+ 
+ let chacha count i =
+   let l = 64 in
+-  if Cs.len i <> l then
++  if Cs.length i <> l then
+     invalid_arg "input must be 16 blocks of 32 bits"
+   else
+     let o = Cs.create l in
diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
index 21bae79ab5f8..b9424718a64e 100644
--- a/pkgs/development/ocaml-modules/chacha/default.nix
+++ b/pkgs/development/ocaml-modules/chacha/default.nix
@@ -17,6 +17,12 @@ buildDunePackage rec {
     sha256 = "sha256-t8dOMQQDpje0QbuOhjSIa3xnXuXcxMVTLENa/rwdgA4=";
   };
 
+  patches = [ ./cstruct-610.patch ];
+
+  postPatch = ''
+    substituteInPlace test/chacha_tests.ml --replace "Cstruct.len" "Cstruct.length"
+  '';
+
   useDune2 = true;
 
   minimumOCamlVersion = "4.02";
diff --git a/pkgs/development/ocaml-modules/cstruct/async.nix b/pkgs/development/ocaml-modules/cstruct/async.nix
index 579f12776c08..cb5bbf855547 100644
--- a/pkgs/development/ocaml-modules/cstruct/async.nix
+++ b/pkgs/development/ocaml-modules/cstruct/async.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, cstruct, async_unix }:
+{ lib, buildDunePackage, cstruct, async_unix, async }:
 
 buildDunePackage rec {
   pname = "cstruct-async";
@@ -6,6 +6,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [
     async_unix
+    async
     cstruct
   ];
 }
diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
index 70f49ab14702..267fff55fc90 100644
--- a/pkgs/development/ocaml-modules/cstruct/default.nix
+++ b/pkgs/development/ocaml-modules/cstruct/default.nix
@@ -1,23 +1,22 @@
-{ lib, fetchurl, buildDunePackage, bigarray-compat, alcotest, ocaml }:
+{ lib, fetchurl, buildDunePackage, fmt, alcotest, crowbar, ocaml }:
 
 buildDunePackage rec {
   pname = "cstruct";
-  version = "6.0.1";
+  version = "6.1.0";
 
   useDune2 = true;
 
-  minimumOCamlVersion = "4.03";
+  minimumOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-v${version}.tbz";
-    sha256 = "4a67bb8f042753453c59eabf0e47865631253ba694091ce6062aac05d47a9bed";
+    url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-${version}.tbz";
+    sha256 = "sha256-Tw0tfWtwSMmeXZ1i5i7T/pV73t5Ws4VWeWIHXJafHYs=";
   };
 
-  propagatedBuildInputs = [ bigarray-compat ];
+  propagatedBuildInputs = [ fmt ];
 
-  # alcotest isn't available for OCaml < 4.05 due to fmt
-  doCheck = lib.versionAtLeast ocaml.version "4.05";
-  checkInputs = [ alcotest ];
+  doCheck = true;
+  checkInputs = [ alcotest crowbar ];
 
   meta = {
     description = "Access C-like structures directly from OCaml";
diff --git a/pkgs/development/ocaml-modules/hacl_x25519/default.nix b/pkgs/development/ocaml-modules/hacl_x25519/default.nix
index 245b61ef1aae..36206fa9f121 100644
--- a/pkgs/development/ocaml-modules/hacl_x25519/default.nix
+++ b/pkgs/development/ocaml-modules/hacl_x25519/default.nix
@@ -10,7 +10,10 @@ buildDunePackage rec {
     sha256 = "sha256-gWdUqOj5c50ObZjO1uULAmoo1ZIyRFxQUaZuQzLMVy0=";
   };
 
-  useDune2 = true;
+  postPatch = ''
+    substituteInPlace src/hacl_x25519.ml --replace "Cstruct.len" "Cstruct.length"
+    substituteInPlace src/hacl_ed25519.ml --replace "Cstruct.len" "Cstruct.length"
+  '';
   propagatedBuildInputs = [ eqaf cstruct ];
   checkInputs = [ alcotest benchmark hex ppx_blob ppx_deriving_yojson stdlib-shims yojson ];
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index 7e8ebba73eb5..afbefb313a89 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -16,6 +16,8 @@ buildDunePackage rec {
   # Make tests compatible with alcotest 1.4.0
   postPatch = ''
     substituteInPlace test/tests.ml --replace 'Fmt.kstrf Alcotest.fail' 'Fmt.kstrf (fun s -> Alcotest.fail s)'
+
+    substituteInPlace src/ramdisk.ml --replace 'Cstruct.len' 'Cstruct.length'
   '';
 
   minimumOCamlVersion = "4.06";
diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
index e34e3ae01462..994909f381be 100644
--- a/pkgs/development/ocaml-modules/nocrypto/default.nix
+++ b/pkgs/development/ocaml-modules/nocrypto/default.nix
@@ -55,6 +55,66 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # cstruct >= 6.0.0 compat
+  postPatch = ''
+    substituteInPlace src/uncommon.ml \
+      --replace ' len cs ' ' Cstruct.length cs ' \
+      --replace 'let n1 = len cs1 and n2 = len cs2 in' 'let n1 = Cstruct.length cs1 and n2 = Cstruct.length cs2 in' \
+      --replace 'let l1 = len cs1 and l2 = len cs2 in' 'let l1 = Cstruct.length cs1 and l2 = Cstruct.length cs2 in' \
+      --replace 'None off (len cs - off)' 'None off (Cstruct.length cs - off)' \
+      --replace '(len src) (len dst)' '(Cstruct.length src) (Cstruct.length dst)' \
+      --replace '(len cs1) (len cs2)' '(Cstruct.length cs1) (Cstruct.length cs2)' \
+      --replace '(len cs -' '(Cstruct.length cs -'
+
+    substituteInPlace src/base64.ml \
+      --replace ' len cs ' ' Cstruct.length cs '
+
+    substituteInPlace src/hash.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+
+    substituteInPlace src/cipher_stream.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+
+    substituteInPlace src/numeric.ml \
+      --replace 'Cstruct.len' 'Cstruct.length' \
+      --replace '(len cs -' '(Cstruct.length cs -'
+
+    substituteInPlace src/ccm.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+
+    substituteInPlace src/gcm.ml \
+      --replace ' len cs ' ' Cstruct.length cs ' \
+      --replace ' len iv ' ' Cstruct.length iv ' \
+      --replace '(len cs' '(Cstruct.length cs'
+
+    substituteInPlace src/cipher_block.ml \
+      --replace ' len cs ' ' Cstruct.length cs ' \
+      --replace ' len src ' ' Cstruct.length src ' \
+      --replace ' len iv ' ' Cstruct.length iv ' \
+      --replace '(len cs -' '(Cstruct.length cs -' \
+      --replace '(len msg' '(Cstruct.length msg' \
+      --replace '(len src' '(Cstruct.length src'
+
+    substituteInPlace src/fortuna.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+
+    substituteInPlace src/rng.ml \
+      --replace ' Cstruct.len' ' Cstruct.length'
+
+    substituteInPlace src/rsa.ml \
+      --replace ' len msg' ' Cstruct.length msg' \
+      --replace ' len em' ' Cstruct.length em' \
+      --replace '(len db' '(Cstruct.length db' \
+      --replace '(len cs' '(Cstruct.length cs' \
+      --replace 'len signature' 'Cstruct.length signature'
+
+    substituteInPlace src/dsa.ml \
+      --replace ' Cstruct.len' ' Cstruct.length'
+
+    substituteInPlace unix/nocrypto_entropy_unix.ml \
+      --replace ' Cstruct.len' ' Cstruct.length'
+  '';
+
   nativeBuildInputs = [ ocaml findlib ocamlbuild cc-wrapper ];
   buildInputs = [ topkg cpuid ocb-stubblr ocamlbuild ];
   propagatedBuildInputs = [ cstruct ppx_deriving ppx_sexp_conv sexplib zarith ] ++ optional withLwt cstruct-lwt;
diff --git a/pkgs/development/ocaml-modules/noise/default.nix b/pkgs/development/ocaml-modules/noise/default.nix
index 59ca274c88dc..f68afbd3bb85 100644
--- a/pkgs/development/ocaml-modules/noise/default.nix
+++ b/pkgs/development/ocaml-modules/noise/default.nix
@@ -25,6 +25,27 @@ buildDunePackage rec {
     sha256 = "sha256-fe3pT7fsuF2hCvXpInsRg6OvARs/eAh1Un454s1osDs=";
   };
 
+  postPatch = ''
+    substituteInPlace tweetnacl/lib/tweetnacl.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace chacha20/lib/chacha20.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace lib/symmetric_state.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace lib/cipher_chacha_poly.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace lib/cipher_aes_gcm.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace lib/state.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace test/unit/test_cipher_aes_gcm.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace test/examples/noise_demo_two_way.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace test/examples/noise_demo_one_way.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+  '';
+
   useDune2 = true;
 
   minimumOCamlVersion = "4.04";
diff --git a/pkgs/development/ocaml-modules/wodan/default.nix b/pkgs/development/ocaml-modules/wodan/default.nix
index 64ca29f20308..8f7f81944e04 100644
--- a/pkgs/development/ocaml-modules/wodan/default.nix
+++ b/pkgs/development/ocaml-modules/wodan/default.nix
@@ -15,6 +15,13 @@ buildDunePackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace src/wodan/crc32c.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+    substituteInPlace src/wodan/wodan.ml \
+      --replace 'Cstruct.len' 'Cstruct.length'
+  '';
+
   minimumOCamlVersion = "4.08";
 
   propagatedBuildInputs = [
