From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.jaxlib: add cudatoolkit_11 in propagatedBuildInputs
Date: Thu, 19 Aug 2021 22:24:47 +0000
Message-ID: <134894.patch.3ea5dbdd720a@nixpkgs.nixlore.dev>
In-Reply-To: <134894@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894/commits/3ea5dbdd720abec9a48665a69e69e5486bfe0fa0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 039c3deb8fc8..af0755bf9dd0 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -2,10 +2,13 @@
 # backend will require some additional work. Those wheels are located here:
 # https://storage.googleapis.com/jax-releases/libtpu_releases.html.
 
-# For future reference, the easiest way to test that the gpu is being used is:
+# For future reference, the easiest way to test the GPU backend is to run
 #   NIX_PATH=.. nix-shell -p python3 python3Packages.jax "python3Packages.jaxlib.override { cudaSupport = true; }"
-#   python -c "from jax.lib import xla_bridge; print(xla_bridge.get_backend().platform)"
-# See https://github.com/google/jax/issues/971#issuecomment-508216439.
+#   python -c "from jax.lib import xla_bridge; assert xla_bridge.get_backend().platform == 'gpu'"
+#   python -c "from jax import random; random.PRNGKey(0)"
+# See https://github.com/google/jax/issues/971#issuecomment-508216439. There's
+# no convenient way to test the GPU backend in the derivation since the nix
+# build environment blocks access to the GPU.
 
 { addOpenGLRunpath, autoPatchelfHook, buildPythonPackage, config, fetchPypi
 , fetchurl, isPy39, lib, stdenv
@@ -66,8 +69,8 @@ buildPythonPackage rec {
     done
   '';
 
-  # pip dependencies
-  propagatedBuildInputs = [ absl-py flatbuffers scipy ];
+  # pip dependencies and optionally cudatoolkit.
+  propagatedBuildInputs = [ absl-py flatbuffers scipy ] ++ lib.optional cudaSupport cudatoolkit_11;
 
   pythonImportsCheck = [ "jaxlib" ];
 
