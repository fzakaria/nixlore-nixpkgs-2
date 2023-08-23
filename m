From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: init at unstable-2023-08-20
Date: Wed, 23 Aug 2023 15:33:05 +0000
Message-ID: <251000.patch.e27c6c0922e7@nixpkgs.nixlore.dev>
In-Reply-To: <251000@nixpkgs.nixlore.dev>
References: <251000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251000/commits/e27c6c0922e7f95285b936c99fca667782f62151
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/stable-diffusion-cpp/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/graphics/stable-diffusion-cpp/default.nix

diff --git a/pkgs/tools/graphics/stable-diffusion-cpp/default.nix b/pkgs/tools/graphics/stable-diffusion-cpp/default.nix
new file mode 100644
index 0000000000000..fda579ac934a6
--- /dev/null
+++ b/pkgs/tools/graphics/stable-diffusion-cpp/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, python3
+, makeWrapper
+, darwin
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: with ps; [ numpy torch safetensors pytorch-lightning ]);
+in
+
+stdenv.mkDerivation {
+  pname = "stable-diffusion-cpp";
+  version = "unstable-2023-08-20";
+
+  src = fetchFromGitHub {
+    owner = "leejet";
+    repo = "stable-diffusion.cpp";
+    rev = "17095dddea68ec228f0ef5d113a41b5f5dd599dc";
+    hash = "sha256-kHQ6qG9tG02AiT4szji5Klkuwf4hjeYdzDoZLMy/I6g=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = lib.optionals stdenv.isDarwin [darwin.apple_sdk_11_0.frameworks.Accelerate];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+
+  postFixup = ''
+    mkdir -p $out/libexec
+    cp ../models/convert.py ../models/vocab.json $out/libexec
+
+    makeWrapper ${pythonEnv}/bin/python $out/bin/sd-convert-to-ggml --add-flags $out/libexec/convert.py
+  '';
+
+  meta = {
+    description = "Stable Diffusion in pure C/C++";
+    longDescription = ''
+      Stable Diffusion in pure C/C++.
+
+      To convert the model to GGML format, as described in the project's README,
+      use the `sd-convert-to-ggml` binary.
+    '';
+    homepage = "https://github.com/leejet/stable-diffusion.cpp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    mainProgram = "sd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ead406f346d8..a4bad4b257dd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13271,6 +13271,8 @@ with pkgs;
 
   stabber = callPackage ../misc/stabber { };
 
+  stable-diffusion-cpp = callPackage ../tools/graphics/stable-diffusion-cpp { };
+
   stacer = libsForQt5.callPackage ../tools/system/stacer { };
 
   starcharts = callPackage ../servers/misc/starcharts { };
