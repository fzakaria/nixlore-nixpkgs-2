From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 21:57:18 +0000
Message-ID: <194634.c1272116014@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272116014
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed one `compiler-rt` build issue, hit another one.

`compiler-rt`'s build now attempts to [detect whether the `ld` used automatically does codesigning](https://github.com/llvm/llvm-project/blob/27ef42bec80b6c010b7b3729ed0528619521a690/compiler-rt/cmake/Modules/AddCompilerRT.cmake#L409-L422), based on version. Our cctools `ld` _is_ too old for this but `postLinkSignHook` handles codesigning for us, regardless.

Unfortunately there doesn't seem to be a way to communicate this to the `compiler-rt` build machinery. In the interest of avoiding making another patch, I tried to add `sigtool` to the derivation and just let the compiler-rt build sign some dylibs twice but unfortunately `compiler-rt`'s build [uses `--sign` instead of `-s`](https://github.com/llvm/llvm-project/blob/978f11c8e8daea581252a08280e6964fb62d016c/compiler-rt/cmake/Modules/AddCompilerRT.cmake#L419) which the `sigtool` in nixpkgs has not been updated to support.

I opened a PR for this (#194994) but given that `sigtool` has many transitive deps and that that PR is likely to trigger many rebuilds I think it's probably faster to just add a compiler-rt patch.
