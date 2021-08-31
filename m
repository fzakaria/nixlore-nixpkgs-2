From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20210802_47e96bb -> pre20210830_50a3586
Date: Tue, 31 Aug 2021 10:40:11 +0000
Message-ID: <136271.c909116497@nixpkgs.nixlore.dev>
In-Reply-To: <136271@nixpkgs.nixlore.dev>
References: <136271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136271#issuecomment-909116497
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(didn't see your comment about the fact you were working on the darwin failure)
I'm getting the following error trying to build on darwin
```
nix> build flags: -j4 -l4 SHELL=/nix/store/q0vakbapiqc42icmhzx7iy54smj9293n-bash-4.4-p23/bin/bash profiledir=\$\(out\)/etc/profile.d
nix>   GEN    Makefile.config
nix>   GEN    src/libexpr/parser-tab.cc
nix>   GEN    src/libexpr/lexer-tab.hh
nix>   GEN    src/nix-channel/unpack-channel.nix.gen.hh
nix>   GEN    src/nix-env/buildenv.nix.gen.hh
nix>   GEN    src/nix/get-env.sh.gen.hh
nix>   GEN    src/libexpr/flake/call-flake.nix.gen.hh
nix>   GEN    src/libexpr/imported-drv-to-derivation.nix.gen.hh
nix>   GEN    src/libexpr/primops/derivation.nix.gen.hh
nix>   GEN    src/libexpr/fetchurl.nix.gen.hh
nix>   CXX    src/libutil/affinity.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/archive.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/args.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/compression.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/compute-levels.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/config.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/error.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/hash.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/json.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/logging.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/rust-ffi.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/serialise.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix> src/libutil/serialise.cc:247:14: warning: 'finish' overrides a member function but is not marked 'override' [-Winconsistent-missing-override]
nix>         void finish() {
nix>              ^
nix> src/libutil/serialise.hh:31:18: note: overridden virtual function is here
nix>     virtual void finish() = 0;
nix>                  ^
nix> 1 warning generated.
nix>   CXX    src/libutil/tarfile.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/thread-pool.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/url.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix>   CXX    src/libutil/util.o
nix> clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
nix> src/libutil/util.cc:1451:30: error: implicit instantiation of undefined template 'std::__1::array<char, 256>'
nix> static std::array<char, 256> base64DecodeChars;
nix>                              ^
nix> /nix/store/w6mp8b25lld3b7s0gvi709dfkw619s36-libcxx-7.1.0-dev/include/c++/v1/__tuple:223:64: note: template is declared here
nix> template <class _Tp, size_t _Size> struct _LIBCPP_TEMPLATE_VIS array;
nix>                                                                ^
nix> 1 error generated.
nix> make: *** [mk/patterns.mk:3: src/libutil/util.o] Error 1
```
