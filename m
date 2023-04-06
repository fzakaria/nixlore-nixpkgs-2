From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: init at unstable-2023-04-06
Date: Thu, 06 Apr 2023 21:53:12 +0000
Message-ID: <225058.patch.365667008db0@nixpkgs.nixlore.dev>
In-Reply-To: <225058@nixpkgs.nixlore.dev>
References: <225058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225058/commits/365667008db00f87e5b678b2c5f0e877fe9293b2
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/llama-cpp/default.nix | 61 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/misc/llama-cpp/default.nix

diff --git a/pkgs/tools/misc/llama-cpp/default.nix b/pkgs/tools/misc/llama-cpp/default.nix
new file mode 100644
index 000000000000..049b66880cb9
--- /dev/null
+++ b/pkgs/tools/misc/llama-cpp/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, darwin
+, makeWrapper
+, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "llama-cpp";
+  version = "unstable-2023-04-06";
+
+  src = fetchFromGitHub {
+    owner = "ggerganov";
+    repo = "llama.cpp";
+    rev = "master-cc9cee8";
+    hash = "sha256-hJzkew4sXcVG4ALWdRwokAGruI+1JtI+Lx4bsVwJ/50=";
+  };
+
+  nativeBuildInputs = [ cmake makeWrapper ];
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Accelerate CoreGraphics CoreVideo ]);
+
+  pythonEnv = python3.withPackages (ps: with ps; [
+    numpy
+    torch
+    numba
+    tqdm
+    sentencepiece
+  ]);
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/libexec
+
+    cp ./bin/main $out/bin/llama-cpp
+    cp ./bin/perplexity $out/bin/llama-cpp-perplexity
+    cp ./bin/embedding $out/bin/llama-cpp-embedding
+    cp ./bin/quantize $out/bin/llama-cpp-quantize
+
+    cp ../*.py $out/libexec/
+
+    for f in $out/libexec/*.py; do
+      makeWrapper ${pythonEnv}/bin/python "$out/bin/$(basename $f .py)" \
+        --add-flags "$f"
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Port of Facebook's LLaMA model in C/C++";
+    homepage = "https://github.com/ggerganov/llama.cpp/";
+    license = licenses.mit;
+    mainProgram = "llama-cpp";
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4057e0ca1dd7..193356aa43bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2626,6 +2626,8 @@ with pkgs;
 
   iqueue = callPackage ../development/libraries/iqueue { };
 
+  llama-cpp = callPackage ../tools/misc/llama-cpp { };
+
   lifecycled = callPackage ../tools/misc/lifecycled { };
 
   lilo = callPackage ../tools/misc/lilo { };
