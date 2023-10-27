From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Fri, 27 Oct 2023 14:14:50 +0000
Message-ID: <241692.c1782991843@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1782991843
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says that `firefox` on `x86_64-linux` fails to build on `staging` and `staging` next due to `pkgsCross.wasi32.stdenv` build failure:

```
$ nix build --no-link -f. pkgsCross.wasi32.stdenv
...
error: builder for '/nix/store/5vj8p42his10xf8s2wp1ddc4aam87r5r-compiler-rt-static-wasm32-unknown-wasi-16.0.6.drv' failed with exit code 1;
       last 10 log lines:
       > [147/148] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-wasm32.dir/clear_cache.c.obj
       > clang-16: warning: argument unused during compilation: '-nostartfiles' [-Wunused-command-line-argument]
       > [148/148] Linking C static library lib/wasi/libclang_rt.builtins-wasm32.a
       > installing
       > install flags: -j16 install
       > [0/1] Install the project...
       > -- Install configuration: "Release"
       > -- Installing: /nix/store/fmry8zba9lydj5zllfawqdx4wfpcqwqr-compiler-rt-static-wasm32-unknown-wasi-16.0.6/lib/wasi/libclang_rt.builtins-wasm32.a
       > ln: failed to create symbolic link './crtbeginS.o': File exists
       > /nix/store/4ly5ar302prwivx61qac1s672if8y5v9-stdenv-linux/setup: line 133: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5vj8p42his10xf8s2wp1ddc4aam87r5r-compiler-rt-static-wasm32-unknown-wasi-16.0.6.drv'.
error: 1 dependencies of derivation '/nix/store/1ip32z2qbqw67x4bbvz635ix57m580ki-wasm32-unknown-wasi-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xd3p6kc0yi31664jcbr37p7b7vys28gc-stdenv-linux.drv' failed to build
```
