From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP fetch tools
Date: Fri, 30 Dec 2022 05:05:17 +0000
Message-ID: <208317.patch.4633d5786964@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317/commits/4633d5786964bd080d3eca5af78a8778e944f304
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catboost/default.nix       | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index 7706b7e97e8b..ca2be52af376 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -36,6 +36,27 @@ buildPythonPackage rec {
     install -Dm444 tools/*/ya-bin $out
   '';
 
+  test = runCommandNoCC "${pname}-ya-cache-${version}" {
+    inherit src;
+    outputHashMode = "recursive";
+    outputHash = {
+      aarch64-darwin = lib.fakeHash;
+      x86_64-darwin = "sha256-XLW6V4HGLOXoCM+ZOEWxATqfxpHjkBOMhabt/IWGvxs=";
+      x86_64-linux = lib.fakeHash;
+    }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+    nativeBuildInputs = [
+      python
+      python.pkgs.setuptools
+      python.pkgs.wheel
+    ];
+  } ''
+    export YA_CACHE_DIR=$(mktemp -d);
+    YA_SOURCE_ROOT="$src" python "$src"/ya make "$src"/catboost/python-package/catboost --no-src-links -DUSE_ARCADIA_PYTHON=no -DOS_SDK=local -DPYTHON_CONFIG=python3-config
+    ls "$YA_CACHE_DIR"
+    mkdir "$out"
+    mv "$YA_CACHE_DIR"/tools "$out"/tools
+  '';
+
   nativeBuildInputs = [
     clang_12
   ];
@@ -48,11 +69,13 @@ buildPythonPackage rec {
 
     cd catboost/python-package
 
+    export YA_CACHE_DIR="$(mktemp -d)"
+    ln -sv "$test"/tools "$YA_CACHE_DIR"/tools
+
     cp "$ya" ./ya-bin
     chmod +x ./ya-bin
     wrapProgram ./ya-bin \
-      --unset PYTHONPATH \
-      --set YA_CACHE_DIR "./"
+      --unset PYTHONPATH
 
     substituteInPlace setup.py \
       --replace "python, ya, " "'./ya-bin', '-v', " \
