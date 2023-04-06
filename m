From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 20:21:27 +0000
Message-ID: <223664.r1375424172@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#pullrequestreview-1375424172
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I'm starting to wrap my head around what's going on here. So IIUC 
* _Compilers_, like gcc, are derivations just like all derivations, usually named `cc`. They also have `cc.lib` outputs where their corresponding `libcxx` _Libraries_ live. A _Compiler_ derivation, `cc`, outputs a naive executable that does not have any knowledge of the _Libraries_ in `cc.lib`.
* A _Compiler_, `cc`, is wrapped with [wrapCCWith](https://github.com/NixOS/nixpkgs/blob/b2b9e9802645a134ded2ab9bf6df4c8b79b2759b/pkgs/top-level/all-packages.nix#L16343) or [wrapCC](https://github.com/NixOS/nixpkgs/blob/b2b9e9802645a134ded2ab9bf6df4c8b79b2759b/pkgs/top-level/all-packages.nix#L16375), producing a _Wrapped Compiler_ that is automatically configured to find certain libraries, possibly (but not necessarily) including `cc.lib`. Confusingly, the _Wrapped Compilers_ are also often named `cc` in which case `cc.cc` is the underlying _Compiler_ and `cc.cc.lib` is the _Compiler_'s corresponding `libcxx`.
* _Wrapped Compilers_ and _Libraries_ (including `libcxx`?) are bundled together into _Standard Environments_, usually named `stdenv`. What wrapping _Standard Environments_ do in addition to _Wrapped Compilers_ is not entirely clear to me. But in this case, `stdenv.cc` is the _Wrapped Compiler_, `stdenv.cc.cc` is the underlying _Compiler_, and `stdenv.cc.cc.lib` is the _Library_ corresponding to the underlying _Compiler_.

The goal of this PR is to build CUDA-related packages with gcc11's _Compiler_ `cc` (as required by CUDA) in tandem with gcc12's `cc.lib` _Library_ (as is used throughout the rest of Nixpkgs). After this PR, `backendStdenv` will be a _Standard Environment_ with a compiler toolchain including gcc11's _Compiler_ `cc`, but building against gcc12's `libcxx` _Library_.

Is this understanding correct? 

Btw, given a _Standard Environment_, say `backendStdenv`, how does one access the appropriate `libcxx` _Library_? I understand that `backendStdenv.cc.cc.lib` is Not The Way...
