From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Call addOpenGLRunpath on nsys libs
Date: Wed, 05 Jan 2022 03:23:35 +0000
Message-ID: <153542.patch.45ac41df73cc@nixpkgs.nixlore.dev>
In-Reply-To: <153542@nixpkgs.nixlore.dev>
References: <153542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153542/commits/45ac41df73cc6b2e91cebe844f264930af0e2939
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index 576640b6ceb7..ab15c996e656 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -223,6 +223,7 @@ stdenv.mkDerivation rec {
     ${lib.optionalString (lib.versionAtLeast version "11") ''
       addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
       addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
+      addOpenGLRunpath $out/target-linux-x64/*
     ''}
   '';
 
