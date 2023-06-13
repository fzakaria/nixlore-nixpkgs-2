From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.jaxlib{-bin}: 0.4.11 -> 0.4.12
Date: Tue, 13 Jun 2023 22:43:41 +0000
Message-ID: <237648.patch.f2ec0f28a8aa@nixpkgs.nixlore.dev>
In-Reply-To: <237648@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648/commits/f2ec0f28a8aa6fac41ed4273b4523d2b4060f176
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/bin.nix     | 10 +++++-----
 pkgs/development/python-modules/jaxlib/default.nix |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index ae5e3fca9b99..9e14bda848e0 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -41,7 +41,7 @@ assert cudaSupport -> lib.versionAtLeast cudatoolkit.version "11.1";
 assert cudaSupport -> lib.versionAtLeast cudnn.version "8.2";
 
 let
-  version = "0.4.11";
+  version = "0.4.12";
 
   pythonVersion = python.pythonVersion;
 
@@ -60,9 +60,9 @@ let
       };
     in
     {
-      "x86_64-linux" = f { platform = "manylinux2014_x86_64"; hash = "sha256-W2yoox631KZLwtL4xwJQxWG5gfTMOAFhsOgv88jVigE="; };
-      "aarch64-darwin" = f { platform = "macosx_11_0_arm64"; hash = "sha256-J9gtMdXBSwzN/mp4ODcZiFnP9Zjs7rMKZX6H6pZKiCQ="; };
-      "x86_64-darwin" = f { platform = "macosx_10_14_x86_64"; hash = "sha256-UOTBafhetO5B4TQx9rsKR0ZaqhaMbYfcRY9BG4zV7sA="; };
+      "x86_64-linux" = f { platform = "manylinux2014_x86_64"; hash = "sha256-8ef5aMP7M3/FetSqfdz2OCaVCt6CLHRSMMsVtV2bCLc="; };
+      "aarch64-darwin" = f { platform = "macosx_11_0_arm64"; hash = "sha256-Opg/DB4wAVSm5L3+G470HiBPDoR/BO4qP0OX9HSbeSo="; };
+      "x86_64-darwin" = f { platform = "macosx_10_14_x86_64"; hash = "sha256-I4zX1vv4L5Ik9eWrJ8fKd0EIt5C9XTN4JlfB8hH+l5c="; };
     };
 
   # Find new releases at https://storage.googleapis.com/jax-releases/jax_releases.html.
@@ -71,7 +71,7 @@ let
   # the correct index.
   gpuSrc = fetchurl {
     url = "https://storage.googleapis.com/jax-releases/cuda11/jaxlib-${version}+cuda11.cudnn86-cp310-cp310-manylinux2014_x86_64.whl";
-    hash = "sha256-z8OOcQPYV2D4spcgp9Pq+Yoy1IpPM3+A2xAILDFTlI4=";
+    hash = "sha256-xc6Nje0WHtMC5nV75zvdN53xSuNTbFSsz1FzHKd8Muo=";
   };
 in
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 53bdd5bbf21d..df6390b6157a 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -52,7 +52,7 @@ let
   inherit (cudaPackages) backendStdenv cudatoolkit cudaFlags cudnn nccl;
 
   pname = "jaxlib";
-  version = "0.4.11";
+  version = "0.4.12";
 
   meta = with lib; {
     description = "JAX is Autograd and XLA, brought together for high-performance machine learning research.";
@@ -145,7 +145,7 @@ let
       repo = "jax";
       # google/jax contains tags for jax and jaxlib. Only use jaxlib tags!
       rev = "refs/tags/${pname}-v${version}";
-      hash = "sha256-plGZ62Kq4faWj8crTPT7n3Ope0bEEfw0nzPEWkI5VDo=";
+      hash = "sha256-2JwEpzB5RwmBjGktppKhCpiaBM0AR20wfsRoQ33lh8Y=";
     };
 
     nativeBuildInputs = [
@@ -254,9 +254,9 @@ let
 
       sha256 =
         if cudaSupport then
-          "sha256-ouV0jezjeVehl+XMlS8+4D5GlTlGPZnS8RDMO8deAzA="
+          "sha256-wpucplv03HQHZ2gWhVq4R798ouPH99T3X4hbu7IRxj4="
         else
-          "sha256-QBGNrjneVDWDFTSOCF4k6U0cvKpZWlmIV42u5nprBGk=";
+          "sha256-v2tCFifMBJbqweZQ2rsw707Zxehu+B+YtxFk1iHdDgc=";
     };
 
     buildAttrs = {
