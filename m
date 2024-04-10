From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on Darwin build machine, cross compiling to iOS simulator host fails with infinite recursion
Date: Wed, 10 Apr 2024 09:43:18 +0000
Message-ID: <177557.c2047046252@nixpkgs.nixlore.dev>
In-Reply-To: <177557@nixpkgs.nixlore.dev>
References: <177557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177557#issuecomment-2047046252
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue cross compiling `aarch64-darwin` from `x86_64-darwin`:

```
error:
       … while calling the 'derivationStrict' builtin

         at /derivation-internal.nix:9:[12](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:13):

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'neverest-0.1.0'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'CARGO_BUILD_RUSTFLAGS' of derivation 'neverest-0.1.0'

         at /nix/store/sa32557rg5adyppq9r4q48kch94x2ny1-source/flake.nix:115:[13](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:14):

          1[14](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:15)|             LD = with pkgs.pkgsCross; "${aarch64-darwin.stdenv.cc}/bin/${aarch64-darwin.stdenv.cc.targetPrefix}cc";
          1[15](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:16)|             CARGO_BUILD_RUSTFLAGS = [ "-C" "linker=${TARGET_CC}" ];
             |             ^
          1[16](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:17)|             postInstall = ''

       … while evaluating derivation 'aarch64-apple-darwin-clang-wrapper-16.0.6'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'aarch64-apple-darwin-clang-wrapper-16.0.6'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:403:7:

          402|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
          403|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
             |       ^
          404|

       … while evaluating derivation 'libcxx-aarch64-apple-darwin-16.0.6'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'stdenv' of derivation 'libcxx-aarch64-apple-darwin-16.0.6'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:377:14:

          376|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          377|       inherit stdenv;
             |              ^
          378|

       … while evaluating derivation 'stdenv-darwin'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-darwin'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/default.nix:126:14:

          1[25](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:26)|
          1[26](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:27)|       inherit initialPath shell
             |              ^
          1[27](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:28)|         defaultNativeBuildInputs defaultBuildInputs;

       … while evaluating derivation 'aarch64-apple-darwin-clang-wrapper-16.0.6'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:[34](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:35)8:7

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'aarch64-apple-darwin-clang-wrapper-16.0.6'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:403:7:

          402|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
          403|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
             |       ^
          404|

       … while evaluating derivation 'compiler-rt-libc-aarch64-apple-darwin-16.0.6'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'stdenv' of derivation 'compiler-rt-libc-aarch64-apple-darwin-16.0.6'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/make-derivation.nix:[37](https://github.com/soywod/pimalaya-release-debug/actions/runs/8626917842/job/23645902776#step:5:38)7:14:

          376|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          377|       inherit stdenv;
             |              ^
          378|

       … while evaluating derivation 'stdenv-darwin'
         whose name attribute is located at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-darwin'

         at /nix/store/9xacbyc7dywnxssdz5xc2nyi7pj0hw3k-source/pkgs/stdenv/generic/default.nix:126:14:

          125|
          126|       inherit initialPath shell
             |              ^
          127|         defaultNativeBuildInputs defaultBuildInputs;

       error: infinite recursion encountered
```
