From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Sun, 01 May 2022 21:19:23 +0000
Message-ID: <169729.c1114339505@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1114339505
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg  that is indeed inevitable, i guess. I had to do some trickery regarding the compilation of `intel-graphics-compiler` and `opencl-clang`, else it would segfault when compiling `intel-compute-runtime` with something like
```
CommandLine Error: Option 'spirv-text' registered more than once!
LLVM ERROR: inconsistency in registered CommandLine options
```
which seems to happen when two different clang compilations are present in the build environment. (guess this is the case when building `opencl-clang` with `buildWithPatches`) 

https://github.com/intel/compute-runtime/issues/519, [llvm ldd related on stackoverflow](https://stackoverflow.com/questions/54273632/llvm-linking-commandline-error-option-help-list-registered-more-than-once-l), [llvm clang related on stackoverflow](https://stackoverflow.com/questions/65509004/clang-llvm-multiple-version-issue), and similar in https://github.com/NixOS/nixpkgs/issues/97401


Now that i have the new versions running, i tried to somehow confirm a working solution and ran `clinfo` like in `nix run nixpkgs#clinfo` and it coredumped with that same message as well, so i'm uncertain if this is caused by my changes or if it failed before that anyway.

Is `clinfo` coredumping for you as well right now, even without the updated versions?
