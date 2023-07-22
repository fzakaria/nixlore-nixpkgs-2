From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] immich: init at 1.79.1
Date: Sat, 22 Jul 2023 09:47:50 +0000
Message-ID: <244803.patch.004606373b50@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803/commits/004606373b5045afc2aeda8adf5bbcb04e69066f
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/immich/default.nix        | 287 +++++++++++++++++++++++++
 pkgs/servers/immich/sources.json       |  15 ++
 pkgs/servers/immich/update.sh          |  40 ++++
 pkgs/tools/misc/immich-cli/default.nix |  27 ---
 pkgs/top-level/all-packages.nix        |   8 +-
 5 files changed, 348 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/servers/immich/default.nix
 create mode 100644 pkgs/servers/immich/sources.json
 create mode 100755 pkgs/servers/immich/update.sh
 delete mode 100644 pkgs/tools/misc/immich-cli/default.nix

diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
new file mode 100644
index 000000000000..6009b3e4b9f3
--- /dev/null
+++ b/pkgs/servers/immich/default.nix
@@ -0,0 +1,287 @@
+{ lib
+, pkgs
+, buildNpmPackage
+, fetchFromGitHub
+, fetchPypi
+, python
+, nodejs
+, nixosTests
+# build-time deps
+, pkg-config
+, makeWrapper
+, cmake
+# runtime deps
+, ffmpeg
+, imagemagick
+, libraw
+, vips
+}:
+let
+  buildNpmPackage' = buildNpmPackage.override { inherit nodejs; };
+  sources = lib.importJSON ./sources.json;
+  inherit (sources) version;
+
+  src = fetchFromGitHub {
+    owner = "immich-app";
+    repo = "immich";
+    rev = "v${version}";
+    inherit (sources) hash;
+  };
+
+  cli = buildNpmPackage' {
+    pname = "immich-cli";
+    inherit version;
+    src = "${src}/cli";
+    inherit (sources.components.cli) npmDepsHash;
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      npm config delete cache
+      npm prune --omit=dev --omit=optional
+
+      mkdir -p $out
+      mv package.json package-lock.json node_modules dist $out/
+
+      makeWrapper ${nodejs}/bin/node $out/bin/cli --add-flags $out/dist/index.js
+
+      runHook postInstall
+    '';
+  };
+
+  web = buildNpmPackage' {
+    pname = "immich-web";
+    inherit version;
+    src = "${src}/web";
+    inherit (sources.components.web) npmDepsHash;
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      npm config delete cache
+      npm prune --omit=dev --omit=optional
+
+      mkdir -p $out
+      mv package.json package-lock.json node_modules build $out/
+
+      makeWrapper ${nodejs}/bin/node $out/bin/web --add-flags $out/build/index.js
+
+      runHook postInstall
+    '';
+  };
+
+  # TODO should be converted to top-level package
+  open-clip-torch = python.pkgs.buildPythonApplication rec {
+    pname = "open-clip-torch";
+    version = "2.20.0";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "mlfoundations";
+      repo = "open_clip";
+      rev = "v${version}";
+      hash = "sha256-Ca4oi2LqleIFAGBJB7YIi4nXe2XhOP6ErDFXgXtJLxM=";
+    };
+
+    nativeBuildInputs = [
+      python.pkgs.setuptools
+      python.pkgs.wheel
+    ];
+
+    propagatedBuildInputs = with python.pkgs; [
+      ftfy
+      huggingface-hub
+      protobuf
+      regex
+      sentencepiece
+      timm
+      torch
+      torchvision
+      tqdm
+    ];
+
+    pythonImportsCheck = [ "open_clip" ];
+
+    meta = with lib; {
+      description = "An open source implementation of CLIP";
+      homepage = "https://github.com/mlfoundations/open_clip";
+      license = licenses.mit;
+      maintainers = with maintainers; [ oddlama ];
+      mainProgram = "open-clip-torch";
+    };
+  };
+
+  # TODO should be converted to top-level package
+  clip-server = python.pkgs.buildPythonApplication rec {
+    pname = "clip-server";
+    version = "0.8.2";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-yhBLXqbV3U1JAGPlfih1bxxBzATHzyGQdNVGKI4DKg8=";
+    };
+
+    nativeBuildInputs = [
+      python.pkgs.setuptools
+      python.pkgs.wheel
+    ];
+
+    pythonImportsCheck = [ "clip_server" ];
+
+    meta = with lib; {
+      description = "Embed images and sentences into fixed-length vectors via CLIP";
+      homepage = "https://pypi.org/project/clip-server/";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ oddlama ];
+      mainProgram = "clip-server";
+    };
+  };
+
+  machine-learning = python.pkgs.buildPythonApplication {
+    pname = "immich-machine-learning";
+    inherit version;
+    src = "${src}/machine-learning";
+    format = "pyproject";
+
+    postPatch = ''
+      rm poetry.lock
+
+      # opencv is named differently, also remove development dependencies not needed at runtime
+      substituteInPlace pyproject.toml \
+        --replace 'opencv-python-headless = "^4.7.0.72"' "" \
+        --replace 'pydantic = "^1.10.8"' ""
+
+      # XXX: Remove these once nix packages reach compatible versions
+      substituteInPlace pyproject.toml \
+        --replace 'pillow = "^9.5.0"' 'pillow = "^10.0.0"'
+
+      # XXX: These can be removed once opencv4 reaches 4.8.0
+      substituteInPlace app/models/facial_recognition.py \
+        --replace ": cv2.Mat" ""
+      substituteInPlace app/test_main.py \
+        --replace ": cv2.Mat" ""
+      substituteInPlace app/main.py \
+        --replace ": cv2.Mat" "" \
+        --replace "-> cv2.Mat" ""
+    '';
+
+    nativeBuildInputs = with python.pkgs; [
+      pythonRelaxDepsHook
+      poetry-core
+      cython
+      makeWrapper
+    ];
+
+    propagatedBuildInputs = with python.pkgs; [
+      aiocache
+      fastapi
+      optimum
+      torchvision
+      rich
+      ftfy
+      open-clip-torch
+      clip-server
+      python-multipart
+      orjson
+      safetensors
+      gunicorn
+      insightface
+      onnxruntime
+      opencv4
+      pillow
+      sentence-transformers
+      torch
+      transformers
+      uvicorn
+    ] ++ python.pkgs.uvicorn.optional-dependencies.standard;
+
+    nativeCheckInputs = with python.pkgs; [
+      pytestCheckHook
+      pytest-asyncio
+      pytest-mock
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share
+      cp log_conf.json $out/share
+      makeWrapper ${python.pkgs.gunicorn}/bin/gunicorn $out/bin/machine-learning \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        --add-flags "app.main:app -k uvicorn.workers.UvicornWorker \
+          -w \"\$MACHINE_LEARNING_WORKERS\" \
+          -b \"\$MACHINE_LEARNING_HOST:\$MACHINE_LEARNING_PORT\" \
+          -t \"\$MACHINE_LEARNING_WORKER_TIMEOUT\" \
+          --log-config-json $out/share/log_conf.json"
+    '';
+
+    preCheck = ''
+      export TRANSFORMERS_CACHE=/tmp
+    '';
+
+    passthru = {
+      inherit python;
+    };
+  };
+in
+buildNpmPackage' {
+  pname = "immich";
+  inherit version;
+  src = "${src}/server";
+  inherit (sources.components.server) npmDepsHash;
+
+  nativeBuildInputs = [
+    pkg-config
+    python
+    makeWrapper
+  ];
+
+  buildInputs = [
+    ffmpeg
+    imagemagick
+    libraw
+    vips # Required for sharp
+  ];
+
+  # Required because vips tries to write to the cache dir
+  makeCacheWritable = true;
+  # TODO not working prePatch = ''
+  # TODO not working   export npm_config_libvips_local_prebuilds="/tmp"
+  # TODO not working '';
+
+  installPhase = ''
+    runHook preInstall
+
+    npm config delete cache
+    npm prune --omit=dev --omit=optional
+
+    mkdir -p $out
+    mv package.json package-lock.json node_modules dist $out/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/admin-cli --add-flags $out/dist/main --add-flags cli
+    makeWrapper ${nodejs}/bin/node $out/bin/microservices --add-flags $out/dist/main --add-flags microservices
+    makeWrapper ${nodejs}/bin/node $out/bin/server --add-flags $out/dist/main --add-flags immich
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit cli web machine-learning;
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "Self-hosted photo and video backup solution";
+    homepage = "https://immich.app/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oddlama ];
+    inherit (nodejs.meta) platforms;
+  };
+}
diff --git a/pkgs/servers/immich/sources.json b/pkgs/servers/immich/sources.json
new file mode 100644
index 000000000000..9e035576b7d5
--- /dev/null
+++ b/pkgs/servers/immich/sources.json
@@ -0,0 +1,15 @@
+{
+  "version": "1.79.1",
+  "hash": "sha256-IzBf2K7pAh4oFHtVdFOChKwZ8GjuRLKwzc2pJGmpvOE=",
+  "components": {
+    "cli": {
+      "npmDepsHash": "sha256-jCbJd0fC1sjMRisRMvVK3kLFdRAxkGbIy+3fL5ZRftQ="
+    },
+    "server": {
+      "npmDepsHash": "sha256-5Q5Rn+75aXWtaHUoiHZwnBv+04+Whz1ZFmGNWqtY35g="
+    },
+    "web": {
+      "npmDepsHash": "sha256-160wDIf7VGkLJuf/L/ewgxpW/HvISVdJsOGwuUJelDE="
+    }
+  }
+}
diff --git a/pkgs/servers/immich/update.sh b/pkgs/servers/immich/update.sh
new file mode 100755
index 000000000000..5331bce02618
--- /dev/null
+++ b/pkgs/servers/immich/update.sh
@@ -0,0 +1,40 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq prefetch-npm-deps nix-prefetch-git nix-prefetch-github coreutils
+
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+if [[ -v GITHUB_TOKEN ]]; then
+    TOKEN_ARGS=(--header "Authorization: token $GITHUB_TOKEN")
+fi
+
+old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
+version=$(curl "${TOKEN_ARGS[@]}" -s "https://api.github.com/repos/immich-app/immich/releases/latest" | jq -r ".tag_name")
+version="${version#v}"
+
+if [[ "$old_version" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+src_hash=$(nix-prefetch-github immich-app immich --rev "v${version}" | jq -r .hash)
+upstream_src="https://raw.githubusercontent.com/immich-app/immich/v$version"
+
+sources_tmp="$(mktemp)"
+cat <<EOF > "$sources_tmp"
+{
+  "version": "$version",
+  "hash": "$src_hash",
+  "components": {}
+}
+EOF
+
+for npm_component in cli server web; do
+    hash=$(prefetch-npm-deps <(curl "${TOKEN_ARGS[@]}" -s "$upstream_src/$npm_component/package-lock.json"))
+    echo "$(jq --arg npm_component "$npm_component" \
+      --arg hash "$hash" \
+      '.components += {($npm_component): {npmDepsHash: $hash}}' \
+      "$sources_tmp")" > "$sources_tmp"
+done
+
+cp "$sources_tmp" sources.json
diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
deleted file mode 100644
index ec1483ccc0c9..000000000000
--- a/pkgs/tools/misc/immich-cli/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "immich-cli";
-  version = "0.41.0";
-
-  src = fetchFromGitHub {
-    owner = "immich-app";
-    repo = "CLI";
-    rev = "v${version}";
-    hash = "sha256-BpJNssNTJZASH5VTgTNJ0ILj0XucWvyn3Y7hQdfCEGQ=";
-  };
-
-  npmDepsHash = "sha256-GOYWPRAzV59iaX32I42dOOEv1niLiDIPagzQ/QBBbKc=";
-
-  meta = {
-    changelog = "https://github.com/immich-app/CLI/releases/tag/${src.rev}";
-    description = "CLI utilities for Immich to help upload images and videos";
-    homepage = "https://github.com/immich-app/CLI";
-    license = lib.licenses.mit;
-    mainProgram = "immich";
-    maintainers = with lib.maintainers; [ felschr ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5473845050dd..c5840069f08d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1854,8 +1854,6 @@ with pkgs;
 
   hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
 
-  immich-cli = callPackage ../tools/misc/immich-cli { };
-
   inherit (callPackage ../tools/networking/ivpn/default.nix {}) ivpn ivpn-service;
 
   jobber = callPackage ../tools/system/jobber { };
@@ -26532,6 +26530,12 @@ with pkgs;
 
   hyp = callPackage ../servers/http/hyp { };
 
+  immich = callPackage ../servers/immich {
+    nodejs = nodejs_18;
+    python = python311;
+  };
+  immich-cli = immich.cli;
+
   peering-manager = callPackage ../servers/web-apps/peering-manager { };
 
   podgrab = callPackage ../servers/misc/podgrab { };
