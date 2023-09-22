From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build in clang stdenv
Date: Fri, 22 Sep 2023 19:18:03 +0000
Message-ID: <216047.c1731927444@nixpkgs.nixlore.dev>
In-Reply-To: <216047@nixpkgs.nixlore.dev>
References: <216047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1731927444
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of stall on this issue here, I dug into the underlying reason and possible fix suggestions.

## TL;DR
bazel uses the canonical name of the compiler to compile c++, `gcc` in `stdenv` and `clang` with `clang13Stdenv`.

In NixOS,
  * `gcc` can compile c++ files without needing the specific `g++` compiler. This is why bazel works with stdenv.
  * `clang` can **not** compile c++ files, and requires to be specifically called as `clang++`. This is different than other Linux distributions so this is why bazel's assumptions how to call the c++ compiler fail to work with `clang13Stdenv`.

## What bazel uses as compiler

The problem seems to be that bazel by default uses the generic compiler driver for c++, so depending on the stdenv, this would be `gcc` or `clang`. Looking at the  cc_wrapper.sh in the local config as suggested by @aherrmann to [inspect the environment](https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1427520187) shows the compiler bazel uses to compile c++ code

Here, using `stdenv`:
```
mkdir -p /tmp/foo ; touch /tmp/foo/WORKSPACE ; cd /tmp/foo 
nix-shell \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.stdenv.mkDerivation { name="foo"; buildInputs = [ pkgs.bazel_6 ];}' \
    --run 'bazel clean --expunge ; bazel sync ; cat $(bazel info output_base)/external/local_config_cc/cc_wrapper.sh'
```
... the wrapper script emits that it uses plain `gcc`:
```
# ...
# Call the C++ compiler
/nix/store/75slks1wr3b3sxr5advswjzg9lvbv9jc-gcc-wrapper-12.3.0/bin/gcc "$@"
```
... and here, using `clang13Stdenv`
```
mkdir -p /tmp/foo ; touch /tmp/foo/WORKSPACE ; cd /tmp/foo 
nix-shell \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.clang13Stdenv.mkDerivation { name="foo"; buildInputs = [ pkgs.bazel_6 ];}' \
    --run 'bazel clean --expunge ; bazel sync ; cat $(bazel info output_base)/external/local_config_cc/cc_wrapper.sh'
```
Now we see that bazel chooses plain `clang`
```
# ...
# Call the C++ compiler
/nix/store/b4y1vzkybpx8ggfrdrn47r21dh44kj0j-clang-wrapper-13.0.1/bin/clang "$@"
```
### Can these compilers deal with C++ ?
So, in both cases, bazel chose the common name of the plain compiler `gcc` and `clang` _assuming_ that if given a c++ program they behave like `g++` and `clang++`.

This does indeed work with `gcc` in nix-os, but does _not_ work with `clang`.

Let's compile a super-simple c++ program including a c++ header with both `gcc` and `clang`:

With `gcc`
```
nix-shell  \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.stdenv.mkDerivation { name="foo";}' \
    --run 'echo "#include <vector>" > /tmp/foo.cc ; gcc -c /tmp/foo.cc -o /tmp/foo.o'
```
This works!

... with `clang`
```
nix-shell  \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.clang13Stdenv.mkDerivation { name="foo";}' \
    --run 'echo "#include <vector>" > /tmp/foo.cc ; clang -c /tmp/foo.cc -o /tmp/foo.o'
```
This emits an error:
```
/tmp/foo.cc:1:10: fatal error: 'vector' file not found
#include <vector>
         ^~~~~~~~
1 error generated.
```
The error indicates that it behaves like a c-compiler and not as a c++ compiler that knows how where to find c++ headers.

It _does_ work, if we use `clang++` as compiler:
```
nix-shell  \
    -E '{ pkgs ? import <nixpkgs> {} }: pkgs.clang13Stdenv.mkDerivation { name="foo";}' \
    --run 'echo "#include <vector>" > /tmp/foo.cc ; clang++ -c /tmp/foo.cc -o /tmp/foo.o'
```
### Conclusion, possible solutions

So all we need is bazel invoking `clang++` instead of `clang`.

There see two possible simple solutions

  * Make `clang` work as driver that also can compile c++ code. This is how it is done in other Linux distributions and would be compatible with the `gcc` behavior. But maybe there is a good reason why `clang` is set up differently in nix-os ?
  * Other solution: Patch bazel in nixos to search for `clang++` instead of `clang` to set up its CXX compiler. (mabye by inspeccting `$CXX` environment variable first ?). With this analysis uncovering the underlying reason, the  @NixOS/bazel maintainers can probably quickly find how to work around that in the bazel set-up, maybe patching the [bzl-file](https://github.com/bazelbuild/bazel/blob/master/tools/cpp/cc_configure.bzl) that configures the toolchain.

I think I would prefer the first solution (fix `clang` to behave like in other Linux distributions and like `gcc`), but I suspect it will be easier to implement the second.
