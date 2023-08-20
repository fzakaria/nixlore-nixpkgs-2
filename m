From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.dalle-mini: 0.1.4 -> 0.1.5
Date: Sun, 20 Aug 2023 13:26:18 +0000
Message-ID: <250349.patch.dedc4085fc93@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349/commits/dedc4085fc93b757ab6e375d19a607b5a1448ca4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dalle-mini/default.nix     | 20 +++++++++++++++++--
 .../dalle-mini/fix-partitionspec-import.patch | 13 ++++++++++++
 .../remove-deprecated-shared-array.patch      | 15 ++++++++++++++
 .../python-modules/transformers/default.nix   | 12 +++++++++++
 4 files changed, 58 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/dalle-mini/fix-partitionspec-import.patch
 create mode 100644 pkgs/development/python-modules/dalle-mini/remove-deprecated-shared-array.patch

diff --git a/pkgs/development/python-modules/dalle-mini/default.nix b/pkgs/development/python-modules/dalle-mini/default.nix
index f20b693d3870..f9ad19919111 100644
--- a/pkgs/development/python-modules/dalle-mini/default.nix
+++ b/pkgs/development/python-modules/dalle-mini/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonRelaxDepsHook
 , einops
 , emoji
 , flax
@@ -24,8 +25,22 @@ buildPythonPackage rec {
 
   format = "setuptools";
 
-  buildInputs = [
-    jaxlib
+  # Those two patches are caused by changes in the latest jax versions.
+  # The devs have chosen to pin jax to an older version for now.
+  # See https://github.com/borisdayma/dalle-mini/commit/8fd8b63f7fe028c4926c4761aaa4f11e593e4526
+  patches = [
+    ./fix-partitionspec-import.patch
+    ./remove-deprecated-shared-array.patch
+  ];
+
+  pythonRelaxDeps = [
+    "flax"
+    "jax"
+    "transformers"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -34,6 +49,7 @@ buildPythonPackage rec {
     flax
     ftfy
     jax
+    jaxlib
     pillow
     transformers
     unidecode
diff --git a/pkgs/development/python-modules/dalle-mini/fix-partitionspec-import.patch b/pkgs/development/python-modules/dalle-mini/fix-partitionspec-import.patch
new file mode 100644
index 000000000000..bd3c9cb71ebf
--- /dev/null
+++ b/pkgs/development/python-modules/dalle-mini/fix-partitionspec-import.patch
@@ -0,0 +1,13 @@
+diff --git a/src/dalle_mini/model/partitions.py b/src/dalle_mini/model/partitions.py
+index 0bcd89d..6d08081 100644
+--- a/src/dalle_mini/model/partitions.py
++++ b/src/dalle_mini/model/partitions.py
+@@ -2,7 +2,7 @@ import re
+ 
+ from flax.core.frozen_dict import freeze
+ from flax.traverse_util import flatten_dict, unflatten_dict
+-from jax.experimental import PartitionSpec as P
++from jax.sharding import PartitionSpec as P
+ 
+ # utils adapted from https://github.com/google-research/google-research/blob/master/flax_models/t5x/partitions.py
+ # Sentinels
diff --git a/pkgs/development/python-modules/dalle-mini/remove-deprecated-shared-array.patch b/pkgs/development/python-modules/dalle-mini/remove-deprecated-shared-array.patch
new file mode 100644
index 000000000000..a5c299787fa0
--- /dev/null
+++ b/pkgs/development/python-modules/dalle-mini/remove-deprecated-shared-array.patch
@@ -0,0 +1,15 @@
+diff --git a/src/dalle_mini/model/modeling.py b/src/dalle_mini/model/modeling.py
+index 25af7a1..9282524 100644
+--- a/src/dalle_mini/model/modeling.py
++++ b/src/dalle_mini/model/modeling.py
+@@ -1602,8 +1602,8 @@ class DalleBart(PretrainedFromWandbMixin, FlaxBartForConditionalGeneration):
+         self,
+         decoder_input_ids,
+         max_length,
+-        attention_mask: Optional[jnp.DeviceArray] = None,
+-        decoder_attention_mask: Optional[jnp.DeviceArray] = None,
++        attention_mask: Optional[jax.Array] = None,
++        decoder_attention_mask: Optional[jax.Array] = None,
+         encoder_outputs=None,
+         **kwargs,
+     ):
diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index e342615d6d66..d71e8e287b2c 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, fetchpatch
 # propagated build inputs
 , filelock
 , huggingface-hub
@@ -76,6 +77,17 @@ buildPythonPackage rec {
     tqdm
   ];
 
+  patches = [
+    # Remove jnp.DeviceArray since it is deprecated
+    # https://github.com/huggingface/transformers/pull/24875
+    # TODO remove in next release
+    (fetchpatch {
+      name = "remove-jnp-device-array.patch";
+      url = "https://github.com/huggingface/transformers/commit/a6e6b1c622d8d08e2510a82cb6266d7b654f1cbf.patch";
+      hash = "sha256-OVT6rGylnXljvaN40cu0StqO22PxBbExkgqi6nG3IrA=";
+    })
+  ];
+
   passthru.optional-dependencies =
   let
     audio = [
