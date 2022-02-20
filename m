From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake cannot find OpenMP with llvmPackages_13.libcxxStdenv
Date: Sun, 20 Feb 2022 14:00:29 +0000
Message-ID: <161062.c1046244393@nixpkgs.nixlore.dev>
In-Reply-To: <161062@nixpkgs.nixlore.dev>
References: <161062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161062#issuecomment-1046244393
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work, but in my mind defeats the purpose of `libcxxStdenv`.

```diff
--- a/default.nix
+++ b/default.nix
@@ -3,5 +3,6 @@ pkgs.llvmPackages_13.libcxxStdenv.mkDerivation {
   name = "omp_test";
   src = ./.;
   nativeBuildInputs = [ pkgs.cmake ];
+  cmakeFlags = [ "-DCMAKE_CXX_FLAGS=-stdlib=libc++" ];
   buildInputs = [ pkgs.llvmPackages_13.openmp ];
 }
```
